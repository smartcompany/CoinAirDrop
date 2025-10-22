class Airdrop {
  final String id;
  final String exchange;
  final String? token;
  final String title;
  final String content;
  final String? summary;
  final String sourceUrl;
  final int riskScore;
  final DateTime? snapshotTime;
  final bool kycRequired;
  final bool verified;
  final DateTime postDate;
  final DateTime createdAt;

  Airdrop({
    required this.id,
    required this.exchange,
    this.token,
    required this.title,
    required this.content,
    this.summary,
    required this.sourceUrl,
    required this.riskScore,
    this.snapshotTime,
    required this.kycRequired,
    required this.verified,
    required this.postDate,
    required this.createdAt,
  });

  factory Airdrop.fromJson(Map<String, dynamic> json) {
    return Airdrop(
      id: json['id'] as String,
      exchange: json['exchange'] as String,
      token: json['token'] as String?,
      title: json['title'] as String,
      content: json['content'] as String,
      summary: json['summary'] as String?,
      sourceUrl: json['source_url'] as String,
      riskScore: json['risk_score'] as int,
      snapshotTime: json['snapshot_time'] != null
          ? DateTime.parse(json['snapshot_time'] as String)
          : null,
      kycRequired: json['kyc_required'] as bool,
      verified: json['verified'] as bool,
      postDate: DateTime.parse(json['post_date'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'exchange': exchange,
      'token': token,
      'title': title,
      'content': content,
      'summary': summary,
      'source_url': sourceUrl,
      'risk_score': riskScore,
      'snapshot_time': snapshotTime?.toIso8601String(),
      'kyc_required': kycRequired,
      'verified': verified,
      'post_date': postDate.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
    };
  }

  String get riskLevel {
    if (riskScore <= 30) return 'Low';
    if (riskScore <= 60) return 'Medium';
    return 'High';
  }

  String get riskEmoji {
    if (riskScore <= 30) return '🟢';
    if (riskScore <= 60) return '🟡';
    return '🔴';
  }
}
