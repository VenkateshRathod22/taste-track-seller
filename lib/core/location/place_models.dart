import '../config/app_config_controller.dart';

class PlacePrediction {
  const PlacePrediction({
    required this.placeId,
    required this.description,
    required this.mainText,
    this.secondaryText,
  });

  final String placeId;
  final String description;
  final String mainText;
  final String? secondaryText;

  factory PlacePrediction.fromJson(Map<String, dynamic> json) {
    return PlacePrediction(
      placeId: json['place_id'] as String? ?? '',
      description: json['description'] as String? ?? '',
      mainText:
          json['main_text'] as String? ?? json['description'] as String? ?? '',
      secondaryText: json['secondary_text'] as String?,
    );
  }
}

class ResolvedPlace {
  const ResolvedPlace({
    this.placeId,
    required this.formattedAddress,
    required this.line1,
    this.line2,
    required this.city,
    this.state,
    this.postalCode,
    required this.country,
    required this.lat,
    required this.lng,
  });

  final String? placeId;
  final String formattedAddress;
  final String line1;
  final String? line2;
  final String city;
  final String? state;
  final String? postalCode;
  final String country;
  final double lat;
  final double lng;

  factory ResolvedPlace.fromJson(Map<String, dynamic> json) {
    return ResolvedPlace(
      placeId: json['place_id'] as String?,
      formattedAddress: json['formatted_address'] as String? ?? '',
      line1: json['line1'] as String? ?? '',
      line2: json['line2'] as String?,
      city: json['city'] as String? ?? '',
      state: json['state'] as String?,
      postalCode: json['postal_code'] as String?,
      country: (json['country'] as String?)?.isNotEmpty == true
          ? json['country'] as String
          : AppConfigController.currentMarket.countryCode,
      lat: (json['lat'] as num?)?.toDouble() ?? 0,
      lng: (json['lng'] as num?)?.toDouble() ?? 0,
    );
  }
}
