class Airdrop {
  final String id;
  final String exchange;
  final String? token;
  final String title;
  final String content;
  final String? summary;
  final String sourceUrl;
  final String? targetUrl;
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
    this.targetUrl,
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
      token: json['token'] as String?, // 서버 필드명에 맞춤
      title: json['title'] as String,
      content: json['content'] as String, // 서버 필드명에 맞춤
      summary: json['summary'] as String?,
      sourceUrl: json['source_url'] as String,
      targetUrl: json['target_url'] as String?,
      riskScore: json['risk_score'] as int,
      snapshotTime: json['snapshot_time'] != null
          ? DateTime.parse(json['snapshot_time'] as String)
          : null,
      kycRequired: json['kyc_required'] as bool? ?? false,
      verified: json['verified'] as bool? ?? false,
      postDate: DateTime.parse(json['post_date'] as String),
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : DateTime.now(), // created_at이 없으면 현재 시간 사용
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
      'target_url': targetUrl,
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
