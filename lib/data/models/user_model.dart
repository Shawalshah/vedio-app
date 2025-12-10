/// User Model
class UserModel {
  final String id;
  final String name;
  final String email;
  final String avatarUrl;
  final bool isPremium;
  final DateTime createdAt;
  final int totalVideos;
  final int totalViews;
  final double earnings;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl = '',
    this.isPremium = false,
    DateTime? createdAt,
    this.totalVideos = 0,
    this.totalViews = 0,
    this.earnings = 0.0,
  }) : createdAt = createdAt ?? DateTime.now();

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      avatarUrl: json['avatar_url'] ?? '',
      isPremium: json['is_premium'] ?? false,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
      totalVideos: json['total_videos'] ?? 0,
      totalViews: json['total_views'] ?? 0,
      earnings: (json['earnings'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'avatar_url': avatarUrl,
      'is_premium': isPremium,
      'created_at': createdAt.toIso8601String(),
      'total_videos': totalVideos,
      'total_views': totalViews,
      'earnings': earnings,
    };
  }

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? avatarUrl,
    bool? isPremium,
    DateTime? createdAt,
    int? totalVideos,
    int? totalViews,
    double? earnings,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      isPremium: isPremium ?? this.isPremium,
      createdAt: createdAt ?? this.createdAt,
      totalVideos: totalVideos ?? this.totalVideos,
      totalViews: totalViews ?? this.totalViews,
      earnings: earnings ?? this.earnings,
    );
  }

  /// Get formatted earnings
  String get formattedEarnings {
    return '\$${earnings.toStringAsFixed(2)}';
  }
}
