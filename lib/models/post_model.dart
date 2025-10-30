class PostModel {
  final String id;
  final String content;
  final List<String> platforms;
  final List<String> mediaUrls;
  final DateTime? scheduledAt;
  final DateTime createdAt;
  final PostStatus status;
  final Map<String, PostPlatformStatus>? platformStatuses;

  PostModel({
    required this.id,
    required this.content,
    required this.platforms,
    this.mediaUrls = const [],
    this.scheduledAt,
    required this.createdAt,
    required this.status,
    this.platformStatuses,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'] as String,
      content: json['post'] as String? ?? json['content'] as String? ?? '',
      platforms: (json['platforms'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      mediaUrls: (json['mediaUrls'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      scheduledAt: json['scheduleDate'] != null
          ? DateTime.parse(json['scheduleDate'] as String)
          : null,
      createdAt: json['created'] != null
          ? DateTime.parse(json['created'] as String)
          : DateTime.now(),
      status: _parseStatus(json['status'] as String?),
      platformStatuses: json['postIds'] != null
          ? (json['postIds'] as Map<String, dynamic>).map(
              (key, value) => MapEntry(
                key,
                PostPlatformStatus(
                  postId: value['id'] as String?,
                  url: value['url'] as String?,
                  status: value['status'] as String?,
                ),
              ),
            )
          : null,
    );
  }

  static PostStatus _parseStatus(String? status) {
    switch (status?.toLowerCase()) {
      case 'scheduled':
        return PostStatus.scheduled;
      case 'posted':
      case 'success':
        return PostStatus.posted;
      case 'failed':
      case 'error':
        return PostStatus.failed;
      case 'draft':
        return PostStatus.draft;
      default:
        return PostStatus.draft;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'post': content,
      'platforms': platforms,
      'mediaUrls': mediaUrls,
      'scheduleDate': scheduledAt?.toIso8601String(),
      'created': createdAt.toIso8601String(),
      'status': status.name,
    };
  }

  PostModel copyWith({
    String? id,
    String? content,
    List<String>? platforms,
    List<String>? mediaUrls,
    DateTime? scheduledAt,
    DateTime? createdAt,
    PostStatus? status,
    Map<String, PostPlatformStatus>? platformStatuses,
  }) {
    return PostModel(
      id: id ?? this.id,
      content: content ?? this.content,
      platforms: platforms ?? this.platforms,
      mediaUrls: mediaUrls ?? this.mediaUrls,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
      platformStatuses: platformStatuses ?? this.platformStatuses,
    );
  }
}

enum PostStatus {
  draft,
  scheduled,
  posted,
  failed,
}

class PostPlatformStatus {
  final String? postId;
  final String? url;
  final String? status;

  PostPlatformStatus({
    this.postId,
    this.url,
    this.status,
  });
}
