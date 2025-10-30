import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/post_model.dart';
import '../services/ayrshare_service.dart';
import 'auth_provider.dart';

// Post State
class PostState {
  final List<PostModel> posts;
  final bool isLoading;
  final String? error;

  PostState({
    this.posts = const [],
    this.isLoading = false,
    this.error,
  });

  PostState copyWith({
    List<PostModel>? posts,
    bool? isLoading,
    String? error,
  }) {
    return PostState(
      posts: posts ?? this.posts,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

// Post Notifier
class PostNotifier extends StateNotifier<PostState> {
  final AyrshareService ayrshareService;

  PostNotifier(this.ayrshareService) : super(PostState());

  Future<void> fetchPosts() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final posts = await ayrshareService.getPostHistory(limit: 50);
      state = state.copyWith(
        posts: posts,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<bool> createPost({
    required String content,
    required List<String> platforms,
    List<String>? mediaUrls,
    DateTime? scheduleDate,
  }) async {
    try {
      await ayrshareService.createPost(
        content: content,
        platforms: platforms,
        mediaUrls: mediaUrls,
        scheduleDate: scheduleDate,
      );

      // Refresh posts after creating
      await fetchPosts();
      return true;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      return false;
    }
  }

  Future<bool> deletePost(String postId) async {
    try {
      await ayrshareService.deletePost(postId);
      
      // Remove from local state
      state = state.copyWith(
        posts: state.posts.where((p) => p.id != postId).toList(),
      );
      
      return true;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      return false;
    }
  }

  List<PostModel> getScheduledPosts() {
    return state.posts
        .where((post) => post.status == PostStatus.scheduled)
        .toList();
  }

  List<PostModel> getPostedPosts() {
    return state.posts
        .where((post) => post.status == PostStatus.posted)
        .toList();
  }

  List<PostModel> getDraftPosts() {
    return state.posts
        .where((post) => post.status == PostStatus.draft)
        .toList();
  }
}

// Provider
final postProvider = StateNotifierProvider<PostNotifier, PostState>((ref) {
  final authState = ref.watch(authProvider);
  final apiKey = authState.user?.apiKey ?? 'demo-api-key';
  final ayrshareService = AyrshareService(apiKey: apiKey);
  
  return PostNotifier(ayrshareService);
});
