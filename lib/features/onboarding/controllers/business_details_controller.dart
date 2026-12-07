import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:async';

import 'package:geolocator/geolocator.dart';

import '../../../core/auth/auth_repository.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/location/address_picker.dart';
import '../../../core/models/seller_onboarding.dart';
import '../../../core/navigation/app_nav.dart';

class BusinessDetailsController extends GetxController {
  BusinessDetailsController({AddressPicker? address})
      : address = address ?? AddressPicker();

  final AddressPicker address;
  final storeName = TextEditingController();
  final bio = TextEditingController();
  final categoryId = RxnInt();
  final businessType = BusinessType.individual.obs;
  final categories = <CatalogCategory>[].obs;
  final isLoading = false.obs;
  final loadFailed = false.obs;
  final isSaving = false.obs;
  final errorMessage = ''.obs;

  /// True when documents were already started, so "back" can return there.
  final hasLaterSteps = false.obs;

  // Kept for screens that still reference the old names.
  static const typeIndividual = BusinessType.individual;
  static const typeRegistered = BusinessType.registered;
  static const typeOptions = BusinessType.options;

  AuthRepository get _auth => Get.find<AuthRepository>();

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    isLoading.value = true;
    loadFailed.value = false;
    errorMessage.value = '';
    try {
      final onboarding = await _auth.fetchOnboarding();
      final cats = await _auth.fetchCategories(module: onboarding.module);
      categories.assignAll(cats);

      if (onboarding.storeName != null) storeName.text = onboarding.storeName!;
      if (onboarding.description != null) bio.text = onboarding.description!;
      if (BusinessType.options.contains(onboarding.businessType)) {
        businessType.value = onboarding.businessType!;
      }
      // No silent pre-pick: the seller chooses a category explicitly.
      final saved = onboarding.primaryCategoryId;
      categoryId.value =
          saved != null && cats.any((c) => c.id == saved) ? saved : null;
      address.load(onboarding.address);
      hasLaterSteps.value = onboarding.onboardingStep != 'business_info';
    } catch (error) {
      loadFailed.value = true;
      errorMessage.value = _auth.mapAuthError(error);
    } finally {
      isLoading.value = false;
    }
  }

  void selectCategory(CatalogCategory category) {
    categoryId.value = category.id;
    errorMessage.value = '';
  }

  void selectType(String value) => businessType.value = value;

  Future<void> continueToDocuments() async {
    if (isSaving.value) return;
    final name = storeName.text.trim();
    if (name.isEmpty) {
      errorMessage.value = l10n.onbErrStoreName;
      return;
    }
    if (categoryId.value == null) {
      errorMessage.value = l10n.onbErrCategory;
      return;
    }
    if (!address.hasSelection) {
      errorMessage.value =
          address.isEmpty ? l10n.onbErrAddressMissing : l10n.onbErrAddressPick;
      return;
    }

    isSaving.value = true;
    errorMessage.value = '';

    try {
      await _auth.updateSellerProfile({
        'store_name': name,
        'description': bio.text.trim().isEmpty ? null : bio.text.trim(),
        'primary_category_id': categoryId.value,
        'business_type': businessType.value,
        'category_ids': [categoryId.value],
        'address': address.toPayload(),
        if (address.zoneId != null) 'zone_id': address.zoneId,
      });
      AppNav.toDocuments(replace: true);
    } catch (error) {
      errorMessage.value = _auth.mapAuthError(error);
    } finally {
      isSaving.value = false;
    }
  }

  void backToDocuments() => AppNav.toDocuments(replace: true);

//* For get current location

  final RxBool isGettingLocation = false.obs;

  final currentLocationText = ''.obs;
  final currentLatitude = RxnDouble();
  final currentLongitude = RxnDouble();

  Future<void> useCurrentLocation() async {
    if (isGettingLocation.value) return;

    isGettingLocation.value = true;
    errorMessage.value = '';

    try {
      // 1. Check whether GPS is enabled.
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        errorMessage.value =
            'Please enable GPS/location services on your device.';

        await Geolocator.openLocationSettings();
        return;
      }

      // 2. Check location permission.
      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied) {
        errorMessage.value =
            'Location permission denied. Please allow location access.';
        return;
      }

      if (permission == LocationPermission.deniedForever) {
        errorMessage.value =
            'Location permission permanently denied. Enable it in app settings.';

        await Geolocator.openAppSettings();
        return;
      }

      // 3. Get current GPS coordinates.
      final Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 20),
        ),
      );

      currentLatitude.value = position.latitude;
      currentLongitude.value = position.longitude;

      log(
        'Latitude: ${position.latitude}, '
        'Longitude: ${position.longitude}',
      );

      // 4. Call backend reverse-geocoding API.
      await address.setFromCoordinates(
        lat: position.latitude,
        lng: position.longitude,
      );

      // 5. Update current location text.
      currentLocationText.value = address.text.text;

      log('Resolved Address: ${address.text.text}');
    } on TimeoutException {
      errorMessage.value = 'Location request timed out. Please try again.';
    } catch (e, stackTrace) {
      errorMessage.value =
          'Unable to get your current address. Please try again.';

      log(
        'Current location error: $e',
        stackTrace: stackTrace,
      );
    } finally {
      isGettingLocation.value = false;
    }
  }

  @override
  void onClose() {
    address.dispose();
    storeName.dispose();
    bio.dispose();
    super.onClose();
  }
}
