import 'package:shared_preferences/shared_preferences.dart';

/// The bundled alarm sounds (assets/sounds/).
enum AlarmSound {
  bell('sounds/order_alarm_bell.wav'),
  chime('sounds/new_order.mp3');

  const AlarmSound(this.asset);

  /// Path under `assets/` as audioplayers' AssetSource expects it.
  final String asset;

  static AlarmSound fromName(String? name) => AlarmSound.values
      .firstWhere((s) => s.name == name, orElse: () => AlarmSound.bell);
}

/// The seller's "Order alarm" preferences, kept on the device.
class AlarmSettings {
  const AlarmSettings({
    this.enabled = true,
    this.sound = AlarmSound.bell,
    this.volume = 1.0,
    this.vibrate = true,
    this.keepAwake = false,
  });

  /// Ring (loop the sound) for new orders until they are handled.
  final bool enabled;
  final AlarmSound sound;

  /// 0.2 – 1.0 of the device volume.
  final double volume;
  final bool vibrate;

  /// Keep the screen on while the store is open and the app is in front.
  final bool keepAwake;

  AlarmSettings copyWith({
    bool? enabled,
    AlarmSound? sound,
    double? volume,
    bool? vibrate,
    bool? keepAwake,
  }) =>
      AlarmSettings(
        enabled: enabled ?? this.enabled,
        sound: sound ?? this.sound,
        volume: volume ?? this.volume,
        vibrate: vibrate ?? this.vibrate,
        keepAwake: keepAwake ?? this.keepAwake,
      );

  static const _kEnabled = 'order_alarm_enabled';
  static const _kSound = 'order_alarm_sound';
  static const _kVolume = 'order_alarm_volume';
  static const _kVibrate = 'order_alarm_vibrate';
  static const _kKeepAwake = 'order_alarm_keep_awake';

  static AlarmSettings read(SharedPreferences prefs) => AlarmSettings(
        enabled: prefs.getBool(_kEnabled) ?? true,
        sound: AlarmSound.fromName(prefs.getString(_kSound)),
        volume: (prefs.getDouble(_kVolume) ?? 1.0).clamp(0.2, 1.0).toDouble(),
        vibrate: prefs.getBool(_kVibrate) ?? true,
        keepAwake: prefs.getBool(_kKeepAwake) ?? false,
      );

  Future<void> write(SharedPreferences prefs) async {
    await prefs.setBool(_kEnabled, enabled);
    await prefs.setString(_kSound, sound.name);
    await prefs.setDouble(_kVolume, volume);
    await prefs.setBool(_kVibrate, vibrate);
    await prefs.setBool(_kKeepAwake, keepAwake);
  }
}
