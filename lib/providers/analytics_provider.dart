import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/ayrshare_service.dart';
import 'auth_provider.dart';

// Analytics State
class AnalyticsState {
  final Map<String, dynamic>? data;
  final bool isLoading;
  final String? error;

  AnalyticsState({
    this.data,
    this.isLoading = false,
    this.error,
  });

  AnalyticsState copyWith({
    Map<String, dynamic>? data,
    bool? isLoading,
    String? error,
  }) {
    return AnalyticsState(
      data: data ?? this.data,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

// Analytics Notifier
class AnalyticsNotifier extends StateNotifier<AnalyticsState> {
  final AyrshareService ayrshareService;

  AnalyticsNotifier(this.ayrshareService) : super(AnalyticsState());

  Future<void> fetchAnalytics({
    String? postId,
    List<String>? platforms,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final data = await ayrshareService.getAnalytics(
        postId: postId,
        platforms: platforms,
      );
      
      state = state.copyWith(
        data: data,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  int getTotalPosts() {
    return state.data?['totalPosts'] as int? ?? 0;
  }

  int getTotalEngagement() {
    final likes = state.data?['totalLikes'] as int? ?? 0;
    final comments = state.data?['totalComments'] as int? ?? 0;
    final shares = state.data?['totalShares'] as int? ?? 0;
    return likes + comments + shares;
  }

  int getTotalReach() {
    return state.data?['totalReach'] as int? ?? 0;
  }

  Map<String, int> getPlatformBreakdown() {
    final breakdown = state.data?['platformBreakdown'] as Map<String, dynamic>?;
    return breakdown?.map((key, value) => MapEntry(key, value as int)) ?? {};
  }
}

// Provider
final analyticsProvider =
    StateNotifierProvider<AnalyticsNotifier, AnalyticsState>((ref) {
  final authState = ref.watch(authProvider);
  final apiKey = authState.user?.apiKey ?? 'demo-api-key';
  final ayrshareService = AyrshareService(apiKey: apiKey);
  
  return AnalyticsNotifier(ayrshareService);
});
