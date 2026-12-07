import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../config/app_config_controller.dart';
import '../network/api_exception.dart';
import 'place_models.dart';
import 'places_repository.dart';
import 'zones_repository.dart';

/// Address search + selection state shared by onboarding (business
/// details) and Store settings: type → suggestions → pick → structured
/// address for `PATCH /api/seller/profile`.
class AddressPicker {
  AddressPicker({PlacesRepository? places, ZonesRepository? zones})
      : _places = places ?? PlacesRepository(),
        _zones = zones ?? ZonesRepository() {
    text.addListener(_onChanged);
  }

  final PlacesRepository _places;
  final ZonesRepository _zones;

  /// The delivery zone the picked pin is in (null = outside every zone),
  /// once [zoneChecked]. Sent as `zone_id` so the store's market and the
  /// customer shop lists follow the address.
  final zone = Rxn<ResolvedZone>();
  final zoneChecked = false.obs;

  int? get zoneId => zone.value?.id;

  final text = TextEditingController();
  final suggestions = <PlacePrediction>[].obs;
  final showSuggestions = false.obs;
  final isSearching = false.obs;
  final error = ''.obs;

  String? _line1;
  String? _line2;
  String? _city;
  String? _state;
  String? _postalCode;
  String _country = AppConfigController.currentMarket.countryCode;
  double? _lat;
  double? _lng;

  Timer? _debounce;
  bool _suppress = false;

  /// True once a suggestion was picked (or a saved address was loaded) and
  /// not edited since.
  bool get hasSelection => _line1 != null && _line1!.trim().isNotEmpty;
  bool get isEmpty => text.text.trim().isEmpty;

  /// Fills from the `address` map of the onboarding payload.
  void load(Map<String, dynamic> address) {
    final line1 = address['line1'] as String?;
    final city = address['city'] as String?;
    _line1 = line1;
    _line2 = address['line2'] as String?;
    _city = city;
    _state = address['state'] as String?;
    _postalCode = address['postal_code'] as String?;
    final country = address['country'] as String?;
    if (country != null && country.isNotEmpty) _country = country;
    _lat = (address['latitude'] as num?)?.toDouble();
    _lng = (address['longitude'] as num?)?.toDouble();

    if ((line1 != null && line1.isNotEmpty) ||
        (city != null && city.isNotEmpty)) {
      _suppress = true;
      text.text =
          [line1, city].where((e) => e != null && e.isNotEmpty).join(', ');
      _suppress = false;
    }
  }

  Map<String, dynamic> toPayload() => {
        'line1': _line1,
        if (_line2 != null && _line2!.isNotEmpty) 'line2': _line2,
        if (_city != null && _city!.isNotEmpty) 'city': _city,
        if (_state != null && _state!.isNotEmpty) 'state': _state,
        if (_postalCode != null && _postalCode!.isNotEmpty)
          'postal_code': _postalCode,
        'country': _country,
        if (_lat != null) 'latitude': _lat,
        if (_lng != null) 'longitude': _lng,
      };

  void _onChanged() {
    if (_suppress) return;
    _debounce?.cancel();
    final query = text.text.trim();

    // Typing again invalidates a previous selection until they pick again.
    _line1 = null;
    _city = null;
    _lat = null;
    _lng = null;

    if (query.length < 3) {
      suggestions.clear();
      showSuggestions.value = false;
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 350), () => _search(query));
  }

  Future<void> _search(String query) async {
    isSearching.value = true;
    try {
      final results = await _places.autocomplete(
        query,
        country: AppConfigController.currentMarket.marketCountryCode,
      );
      if (text.text.trim() != query) return; // a newer query is pending
      suggestions.assignAll(results);
      showSuggestions.value = results.isNotEmpty;
    } catch (e) {
      suggestions.clear();
      showSuggestions.value = false;
      error.value = friendlyError(e);
    } finally {
      isSearching.value = false;
    }
  }

  Future<void> select(PlacePrediction prediction) async {
    isSearching.value = true;
    showSuggestions.value = false;
    error.value = '';
    try {
      final place = await _places.placeDetails(prediction.placeId);
      _line1 = place.line1;
      _line2 = place.line2;
      _city = place.city;
      _state = place.state;
      _postalCode = place.postalCode;
      _country = place.country;
      _lat = place.lat;
      _lng = place.lng;
      _checkZone();

      _suppress = true;
      text.text = place.formattedAddress.isNotEmpty
          ? place.formattedAddress
          : [place.line1, place.city].where((e) => e.isNotEmpty).join(', ');
      text.selection = TextSelection.collapsed(offset: text.text.length);
      _suppress = false;
      suggestions.clear();
    } catch (e) {
      error.value = friendlyError(e);
    } finally {
      isSearching.value = false;
    }
  }

  Future<void> _checkZone() async {
    final lat = _lat;
    final lng = _lng;
    zone.value = null;
    zoneChecked.value = false;
    if (lat == null || lng == null) return;
    try {
      zone.value = await _zones.resolve(lat, lng);
      zoneChecked.value = true;
    } catch (_) {
      // Unknown: the server resolves the zone itself on save.
    }
  }

//* for
  Future<void> setFromCoordinates({
    required double lat,
    required double lng,
  }) async {
    // Cancel any pending autocomplete request.
    _debounce?.cancel();

    final place = await _places.reverseGeocode(
      lat: lat,
      lng: lng,
    );

    // Populate the structured address directly.
    _line1 = place.line1;
    _line2 = place.line2;
    _city = place.city;
    _state = place.state;
    _postalCode = place.postalCode;
    _country = place.country;

    _lat = place.lat;
    _lng = place.lng;

    // Prevent the text listener from calling autocomplete.
    _suppress = true;

    try {
      text.text = place.formattedAddress.isNotEmpty
          ? place.formattedAddress
          : [place.line1, place.city].where((e) => e.isNotEmpty).join(', ');

      text.selection = TextSelection.collapsed(
        offset: text.text.length,
      );
    } finally {
      _suppress = false;
    }

    suggestions.clear();
    showSuggestions.value = false;
    error.value = '';

    // Resolve the delivery zone using GPS coordinates.
    _checkZone();
  }

  void clearSuggestions() {
    showSuggestions.value = false;
    suggestions.clear();
  }

  void dispose() {
    _debounce?.cancel();
    text.removeListener(_onChanged);
    text.dispose();
  }
}
