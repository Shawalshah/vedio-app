/// Video Model
class VideoModel {
  final String id;
  final String title;
  final String thumbnailUrl;
  final String videoUrl;
  final String category;
  final String uploaderId;
  final String uploaderName;
  final String uploaderAvatar;
  final DateTime uploadedAt;
  final int views;
  final int likes;
  final Duration duration;
  final bool isNewArrival;

  VideoModel({
    required this.id,
    required this.title,
    required this.thumbnailUrl,
    required this.videoUrl,
    required this.category,
    required this.uploaderId,
    required this.uploaderName,
    required this.uploaderAvatar,
    required this.uploadedAt,
    this.views = 0,
    this.likes = 0,
    this.duration = Duration.zero,
    this.isNewArrival = false,
  });

  /// Check if video was uploaded within last 24 hours
  bool get isNew {
    final now = DateTime.now();
    final difference = now.difference(uploadedAt);
    return difference.inHours < 24;
  }

  /// Format duration as MM:SS
  String get formattedDuration {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  /// Format view count
  String get formattedViews {
    if (views >= 1000000) {
      return '${(views / 1000000).toStringAsFixed(1)}M views';
    } else if (views >= 1000) {
      return '${(views / 1000).toStringAsFixed(1)}K views';
    }
    return '$views views';
  }

  /// Format upload time
  String get formattedUploadTime {
    final now = DateTime.now();
    final difference = now.difference(uploadedAt);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else if (difference.inDays < 30) {
      return '${(difference.inDays / 7).floor()}w ago';
    } else if (difference.inDays < 365) {
      return '${(difference.inDays / 30).floor()}mo ago';
    }
    return '${(difference.inDays / 365).floor()}y ago';
  }

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      thumbnailUrl: json['thumbnail_url'] ?? '',
      videoUrl: json['video_url'] ?? '',
      category: json['category'] ?? '',
      uploaderId: json['uploader_id'] ?? '',
      uploaderName: json['uploader_name'] ?? '',
      uploaderAvatar: json['uploader_avatar'] ?? '',
      uploadedAt: json['uploaded_at'] != null
          ? DateTime.parse(json['uploaded_at'])
          : DateTime.now(),
      views: json['views'] ?? 0,
      likes: json['likes'] ?? 0,
      duration: Duration(seconds: json['duration'] ?? 0),
      isNewArrival: json['is_new_arrival'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'thumbnail_url': thumbnailUrl,
      'video_url': videoUrl,
      'category': category,
      'uploader_id': uploaderId,
      'uploader_name': uploaderName,
      'uploader_avatar': uploaderAvatar,
      'uploaded_at': uploadedAt.toIso8601String(),
      'views': views,
      'likes': likes,
      'duration': duration.inSeconds,
      'is_new_arrival': isNewArrival,
    };
  }

  VideoModel copyWith({
    String? id,
    String? title,
    String? thumbnailUrl,
    String? videoUrl,
    String? category,
    String? uploaderId,
    String? uploaderName,
    String? uploaderAvatar,
    DateTime? uploadedAt,
    int? views,
    int? likes,
    Duration? duration,
    bool? isNewArrival,
  }) {
    return VideoModel(
      id: id ?? this.id,
      title: title ?? this.title,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      videoUrl: videoUrl ?? this.videoUrl,
      category: category ?? this.category,
      uploaderId: uploaderId ?? this.uploaderId,
      uploaderName: uploaderName ?? this.uploaderName,
      uploaderAvatar: uploaderAvatar ?? this.uploaderAvatar,
      uploadedAt: uploadedAt ?? this.uploadedAt,
      views: views ?? this.views,
      likes: likes ?? this.likes,
      duration: duration ?? this.duration,
      isNewArrival: isNewArrival ?? this.isNewArrival,
    );
  }
}
