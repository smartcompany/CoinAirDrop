class UserPreferences {
  final String userId;
  final List<String> exchanges;
  final List<String> chains;
  final double? minReward;
  final int maxRiskLevel;
  final bool pushEnabled;
  final String? fcmToken;

  UserPreferences({
    required this.userId,
    required this.exchanges,
    required this.chains,
    this.minReward,
    required this.maxRiskLevel,
    required this.pushEnabled,
    this.fcmToken,
  });

  factory UserPreferences.fromJson(Map<String, dynamic> json) {
    return UserPreferences(
      userId: json['user_id'] as String,
      exchanges: List<String>.from(json['exchanges'] as List),
      chains: List<String>.from(json['chains'] as List),
      minReward: json['min_reward'] != null
          ? (json['min_reward'] as num).toDouble()
          : null,
      maxRiskLevel: json['max_risk_level'] as int,
      pushEnabled: json['push_enabled'] as bool,
      fcmToken: json['fcm_token'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'exchanges': exchanges,
      'chains': chains,
      'min_reward': minReward,
      'max_risk_level': maxRiskLevel,
      'push_enabled': pushEnabled,
      'fcm_token': fcmToken,
    };
  }

  UserPreferences copyWith({
    String? userId,
    List<String>? exchanges,
    List<String>? chains,
    double? minReward,
    int? maxRiskLevel,
    bool? pushEnabled,
    String? fcmToken,
  }) {
    return UserPreferences(
      userId: userId ?? this.userId,
      exchanges: exchanges ?? this.exchanges,
      chains: chains ?? this.chains,
      minReward: minReward ?? this.minReward,
      maxRiskLevel: maxRiskLevel ?? this.maxRiskLevel,
      pushEnabled: pushEnabled ?? this.pushEnabled,
      fcmToken: fcmToken ?? this.fcmToken,
    );
  }
}
