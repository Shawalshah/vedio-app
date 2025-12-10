import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../data/models/user_model.dart';
import '../../data/services/auth_service.dart';
import '../../data/services/storage_service.dart';

/// Auth ViewModel - Manages authentication state
class AuthViewModel extends ChangeNotifier {
  final AuthService _authService;
  final StorageService _storageService;

  AuthViewModel(this._authService, this._storageService);

  UserModel? _currentUser;
  bool _isLoading = true;
  bool _isAuthenticated = false;

  // Getters
  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _isAuthenticated;
  bool get isOnboardingComplete => _storageService.isOnboardingComplete;

  /// Initialize auth state
  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    // Check if user is already logged in
    final firebaseUser = _authService.currentUser;
    if (firebaseUser != null) {
      _currentUser = await _authService.getUserData(firebaseUser.uid);
      _isAuthenticated = _currentUser != null;
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Listen to auth state changes
  void listenToAuthChanges() {
    _authService.authStateChanges.listen((User? user) async {
      if (user != null) {
        _currentUser = await _authService.getUserData(user.uid);
        _isAuthenticated = _currentUser != null;
      } else {
        _currentUser = null;
        _isAuthenticated = false;
      }
      notifyListeners();
    });
  }

  /// Register new user
  Future<AuthResult> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final result = await _authService.register(
      name: name,
      email: email,
      password: password,
    );

    if (result.isSuccess && result.user != null) {
      _currentUser = result.user;
      _isAuthenticated = true;
      
      // Save user data locally
      await _storageService.saveUserData(
        id: result.user!.id,
        name: result.user!.name,
        email: result.user!.email,
      );
      
      notifyListeners();
    }

    return result;
  }

  /// Login user
  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    final result = await _authService.login(
      email: email,
      password: password,
    );

    if (result.isSuccess && result.user != null) {
      _currentUser = result.user;
      _isAuthenticated = true;
      
      // Save user data locally
      await _storageService.saveUserData(
        id: result.user!.id,
        name: result.user!.name,
        email: result.user!.email,
        avatar: result.user!.avatarUrl,
        isPremium: result.user!.isPremium,
      );
      
      notifyListeners();
    }

    return result;
  }

  /// Logout user
  Future<void> logout() async {
    await _authService.logout();
    await _storageService.clearAll();
    _currentUser = null;
    _isAuthenticated = false;
    notifyListeners();
  }

  /// Delete account
  Future<AuthResult> deleteAccount() async {
    final result = await _authService.deleteAccount();

    if (result.isSuccess) {
      await _storageService.clearAll();
      _currentUser = null;
      _isAuthenticated = false;
      notifyListeners();
    }

    return result;
  }

  /// Update user profile
  Future<bool> updateProfile({
    String? name,
    String? email,
    String? avatarUrl,
  }) async {
    if (_currentUser == null) return false;

    final updatedUser = _currentUser!.copyWith(
      name: name ?? _currentUser!.name,
      email: email ?? _currentUser!.email,
      avatarUrl: avatarUrl ?? _currentUser!.avatarUrl,
    );

    final success = await _authService.updateUserData(updatedUser);

    if (success) {
      _currentUser = updatedUser;
      await _storageService.saveUserData(
        id: updatedUser.id,
        name: updatedUser.name,
        email: updatedUser.email,
        avatar: updatedUser.avatarUrl,
      );
      notifyListeners();
    }

    return success;
  }

  /// Reset password
  Future<AuthResult> resetPassword(String email) async {
    return await _authService.resetPassword(email);
  }

  /// Complete onboarding
  Future<void> completeOnboarding() async {
    await _storageService.setOnboardingComplete(true);
    notifyListeners();
  }
}
