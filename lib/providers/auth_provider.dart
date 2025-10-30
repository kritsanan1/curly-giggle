import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/app_constants.dart';
import '../models/user_model.dart';

// Auth State
class AuthState {
  final UserModel? user;
  final bool isLoading;
  final String? error;
  final bool isAuthenticated;

  AuthState({
    this.user,
    this.isLoading = false,
    this.error,
    this.isAuthenticated = false,
  });

  AuthState copyWith({
    UserModel? user,
    bool? isLoading,
    String? error,
    bool? isAuthenticated,
  }) {
    return AuthState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );
  }
}

// Auth Notifier
class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(AuthState()) {
    _checkAuthStatus();
  }

  Future<void> _checkAuthStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool(AppConstants.keyIsLoggedIn) ?? false;

    if (isLoggedIn) {
      final email = prefs.getString(AppConstants.keyUserEmail);
      final apiKey = prefs.getString(AppConstants.keyApiKey);

      if (email != null) {
        final user = UserModel(
          id: email.hashCode.toString(),
          email: email,
          apiKey: apiKey,
          createdAt: DateTime.now(),
        );

        state = state.copyWith(
          user: user,
          isAuthenticated: true,
        );
      }
    }
  }

  Future<void> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));

      // For demo purposes - in production, validate against your backend
      if (email.isNotEmpty && password.length >= 6) {
        final user = UserModel(
          id: email.hashCode.toString(),
          email: email,
          name: email.split('@')[0],
          createdAt: DateTime.now(),
          lastLoginAt: DateTime.now(),
        );

        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool(AppConstants.keyIsLoggedIn, true);
        await prefs.setString(AppConstants.keyUserEmail, email);

        state = state.copyWith(
          user: user,
          isAuthenticated: true,
          isLoading: false,
        );
      } else {
        throw Exception('Invalid email or password');
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> signup(String email, String password, String name) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));

      if (email.isNotEmpty && password.length >= 6 && name.isNotEmpty) {
        final user = UserModel(
          id: email.hashCode.toString(),
          email: email,
          name: name,
          createdAt: DateTime.now(),
        );

        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool(AppConstants.keyIsLoggedIn, true);
        await prefs.setString(AppConstants.keyUserEmail, email);

        state = state.copyWith(
          user: user,
          isAuthenticated: true,
          isLoading: false,
        );
      } else {
        throw Exception('Please fill all fields correctly');
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    state = AuthState();
  }

  Future<void> updateApiKey(String apiKey) async {
    if (state.user != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(AppConstants.keyApiKey, apiKey);

      state = state.copyWith(
        user: state.user!.copyWith(apiKey: apiKey),
      );
    }
  }
}

// Provider
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});
