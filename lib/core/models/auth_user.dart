class AuthUser {
  const AuthUser({
    required this.id,
    required this.name,
    this.phone,
    this.email,
    this.avatar,
    this.role = 'seller',
    this.status = 'pending',
    this.hasDefaultAddress = false,
    this.walletBalance = 0,
    this.referralCode,
    this.isNewUser = false,
    this.deletionScheduledFor,
  });

  final int id;
  final String name;
  final String? phone;
  final String? email;
  final String? avatar;
  final String role;
  final String status;
  final bool hasDefaultAddress;
  final double walletBalance;
  final String? referralCode;
  final bool isNewUser;

  /// Set while an account deletion waits out its grace period.
  final DateTime? deletionScheduledFor;

  bool get isSeller => role == 'seller';

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    return AuthUser(
      id: (json['id'] as num).toInt(),
      // Empty when the server has no name yet; screens show their own
      // localized fallback instead of a brand string.
      name: (json['name'] as String?)?.trim() ?? '',
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      avatar: json['avatar'] as String?,
      role: json['role'] as String? ?? 'seller',
      status: json['status'] as String? ?? 'pending',
      hasDefaultAddress: json['has_default_address'] as bool? ?? false,
      walletBalance: _toDouble(json['wallet_balance']),
      referralCode: json['referral_code'] as String?,
      isNewUser: json['is_new_user'] as bool? ?? false,
      deletionScheduledFor:
          DateTime.tryParse(json['deletion_scheduled_for']?.toString() ?? ''),
    );
  }

  static double _toDouble(dynamic value) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? 0;
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'phone': phone,
        'email': email,
        'avatar': avatar,
        'role': role,
        'status': status,
        'has_default_address': hasDefaultAddress,
        'wallet_balance': walletBalance,
        'referral_code': referralCode,
        'is_new_user': isNewUser,
        'deletion_scheduled_for': deletionScheduledFor?.toIso8601String(),
      };

  AuthUser copyWith({bool? isNewUser}) {
    return AuthUser(
      id: id,
      name: name,
      phone: phone,
      email: email,
      avatar: avatar,
      role: role,
      status: status,
      hasDefaultAddress: hasDefaultAddress,
      walletBalance: walletBalance,
      referralCode: referralCode,
      isNewUser: isNewUser ?? this.isNewUser,
      deletionScheduledFor: deletionScheduledFor,
    );
  }
}
