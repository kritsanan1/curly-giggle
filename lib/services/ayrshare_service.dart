import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/app_constants.dart';
import '../models/post_model.dart';

class AyrshareService {
  final String apiKey;
  final String baseUrl = AppConstants.ayrshareBaseUrl;

  AyrshareService({required this.apiKey});

  Map<String, String> get _headers => {
        'Authorization': 'Bearer $apiKey',
        'Content-Type': 'application/json',
      };

  // Create a new post
  Future<Map<String, dynamic>> createPost({
    required String content,
    required List<String> platforms,
    List<String>? mediaUrls,
    DateTime? scheduleDate,
    Map<String, dynamic>? additionalParams,
  }) async {
    try {
      final body = {
        'post': content,
        'platforms': platforms,
        if (mediaUrls != null && mediaUrls.isNotEmpty) 'mediaUrls': mediaUrls,
        if (scheduleDate != null)
          'scheduleDate': scheduleDate.toIso8601String(),
        ...?additionalParams,
      };

      final response = await http.post(
        Uri.parse('$baseUrl/post'),
        headers: _headers,
        body: jsonEncode(body),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      } else {
        throw Exception(
            'Failed to create post: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      throw Exception('Error creating post: $e');
    }
  }

  // Get post history
  Future<List<PostModel>> getPostHistory({
    int? limit,
    int? offset,
  }) async {
    try {
      final queryParams = <String, String>{};
      if (limit != null) queryParams['limit'] = limit.toString();
      if (offset != null) queryParams['offset'] = offset.toString();

      final uri = Uri.parse('$baseUrl/history').replace(
        queryParameters: queryParams.isNotEmpty ? queryParams : null,
      );

      final response = await http.get(uri, headers: _headers);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final posts = (data['posts'] as List<dynamic>?)
                ?.map((json) => PostModel.fromJson(json as Map<String, dynamic>))
                .toList() ??
            [];
        return posts;
      } else {
        throw Exception(
            'Failed to fetch post history: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      throw Exception('Error fetching post history: $e');
    }
  }

  // Delete a post
  Future<bool> deletePost(String postId) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/delete'),
        headers: _headers,
        body: jsonEncode({'id': postId}),
      );

      if (response.statusCode == 200) {
        return true;
      } else {
        throw Exception(
            'Failed to delete post: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      throw Exception('Error deleting post: $e');
    }
  }

  // Upload media
  Future<String> uploadMedia(String filePath) async {
    try {
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl/media/upload'),
      );

      request.headers.addAll(_headers);
      request.files.add(await http.MultipartFile.fromPath('file', filePath));

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        return data['url'] as String;
      } else {
        throw Exception(
            'Failed to upload media: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      throw Exception('Error uploading media: $e');
    }
  }

  // Get analytics
  Future<Map<String, dynamic>> getAnalytics({
    String? postId,
    List<String>? platforms,
  }) async {
    try {
      final queryParams = <String, String>{};
      if (postId != null) queryParams['id'] = postId;
      if (platforms != null) {
        queryParams['platforms'] = platforms.join(',');
      }

      final uri = Uri.parse('$baseUrl/analytics').replace(
        queryParameters: queryParams.isNotEmpty ? queryParams : null,
      );

      final response = await http.get(uri, headers: _headers);

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      } else {
        throw Exception(
            'Failed to fetch analytics: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      throw Exception('Error fetching analytics: $e');
    }
  }

  // Get comments
  Future<List<Map<String, dynamic>>> getComments({String? postId}) async {
    try {
      final queryParams = <String, String>{};
      if (postId != null) queryParams['id'] = postId;

      final uri = Uri.parse('$baseUrl/comments').replace(
        queryParameters: queryParams.isNotEmpty ? queryParams : null,
      );

      final response = await http.get(uri, headers: _headers);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return (data['comments'] as List<dynamic>?)
                ?.map((e) => e as Map<String, dynamic>)
                .toList() ??
            [];
      } else {
        throw Exception(
            'Failed to fetch comments: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      throw Exception('Error fetching comments: $e');
    }
  }

  // Reply to comment
  Future<bool> replyToComment({
    required String postId,
    required String commentId,
    required String message,
    required String platform,
  }) async {
    try {
      final body = {
        'id': postId,
        'commentId': commentId,
        'message': message,
        'platform': platform,
      };

      final response = await http.post(
        Uri.parse('$baseUrl/comments/reply'),
        headers: _headers,
        body: jsonEncode(body),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        throw Exception(
            'Failed to reply to comment: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      throw Exception('Error replying to comment: $e');
    }
  }

  // Get social profiles
  Future<List<Map<String, dynamic>>> getSocialProfiles() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/profiles'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return (data['profiles'] as List<dynamic>?)
                ?.map((e) => e as Map<String, dynamic>)
                .toList() ??
            [];
      } else {
        throw Exception(
            'Failed to fetch profiles: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      throw Exception('Error fetching profiles: $e');
    }
  }

  // Shorten URL
  Future<String> shortenUrl(String url) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/shorten'),
        headers: _headers,
        body: jsonEncode({'url': url}),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        return data['shortUrl'] as String;
      } else {
        throw Exception(
            'Failed to shorten URL: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      throw Exception('Error shortening URL: $e');
    }
  }
}
