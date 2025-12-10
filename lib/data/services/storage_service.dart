import 'package:shared_preferences/shared_preferences.dart';

/// Local Storage Service using SharedPreferences
class StorageService {
  static const String _keyOnboardingComplete = 'onboarding_complete';
  static const String _keyUserId = 'user_id';
  static const String _keyUserName = 'user_name';
  static const String _keyUserEmail = 'user_email';
  static const String _keyUserAvatar = 'user_avatar';
  static const String _keyIsPremium = 'is_premium';
  
  late SharedPreferences _prefs;
  
  /// Initialize SharedPreferences
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }
  
  /// Check if onboarding is complete
  bool get isOnboardingComplete {
    return _prefs.getBool(_keyOnboardingComplete) ?? false;
  }
  
  /// Set onboarding complete
  Future<void> setOnboardingComplete(bool value) async {
    await _prefs.setBool(_keyOnboardingComplete, value);
  }
  
  /// Get stored user ID
  String? get userId => _prefs.getString(_keyUserId);
  
  /// Set user ID
  Future<void> setUserId(String value) async {
    await _prefs.setString(_keyUserId, value);
  }
  
  /// Get stored user name
  String? get userName => _prefs.getString(_keyUserName);
  
  /// Set user name
  Future<void> setUserName(String value) async {
    await _prefs.setString(_keyUserName, value);
  }
  
  /// Get stored user email
  String? get userEmail => _prefs.getString(_keyUserEmail);
  
  /// Set user email
  Future<void> setUserEmail(String value) async {
    await _prefs.setString(_keyUserEmail, value);
  }
  
  /// Get stored user avatar
  String? get userAvatar => _prefs.getString(_keyUserAvatar);
  
  /// Set user avatar
  Future<void> setUserAvatar(String value) async {
    await _prefs.setString(_keyUserAvatar, value);
  }
  
  /// Check if user is premium
  bool get isPremium => _prefs.getBool(_keyIsPremium) ?? false;
  
  /// Set premium status
  Future<void> setIsPremium(bool value) async {
    await _prefs.setBool(_keyIsPremium, value);
  }
  
  /// Clear all stored data
  Future<void> clearAll() async {
    await _prefs.clear();
  }
  
  /// Save user data
  Future<void> saveUserData({
    required String id,
    required String name,
    required String email,
    String? avatar,
    bool isPremium = false,
  }) async {
    await setUserId(id);
    await setUserName(name);
    await setUserEmail(email);
    if (avatar != null) await setUserAvatar(avatar);
    await setIsPremium(isPremium);
  }
}
