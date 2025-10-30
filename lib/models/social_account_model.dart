class SocialAccountModel {
  final String id;
  final String platform;
  final String? username;
  final String? displayName;
  final String? profileImage;
  final bool isConnected;
  final DateTime? connectedAt;
  final Map<String, dynamic>? metadata;

  SocialAccountModel({
    required this.id,
    required this.platform,
    this.username,
    this.displayName,
    this.profileImage,
    required this.isConnected,
    this.connectedAt,
    this.metadata,
  });

  factory SocialAccountModel.fromJson(Map<String, dynamic> json) {
    return SocialAccountModel(
      id: json['id'] as String,
      platform: json['platform'] as String,
      username: json['username'] as String?,
      displayName: json['displayName'] as String?,
      profileImage: json['profileImage'] as String?,
      isConnected: json['isConnected'] as bool? ?? false,
      connectedAt: json['connectedAt'] != null
          ? DateTime.parse(json['connectedAt'] as String)
          : null,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'platform': platform,
      'username': username,
      'displayName': displayName,
      'profileImage': profileImage,
      'isConnected': isConnected,
      'connectedAt': connectedAt?.toIso8601String(),
      'metadata': metadata,
    };
  }
}
