import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

class UserSessionService {
  static const String _userKey = 'current_user';
  static UserModel? _currentUser;
  static SharedPreferences? _prefs;

  /// Initialize the session service
  static Future<void> initialize() async {
    _prefs ??= await SharedPreferences.getInstance();
    await _loadUserFromStorage();
  }

  /// Set the current logged-in user
  static Future<void> setCurrentUser(UserModel user) async {
    _currentUser = user;
    await _saveUserToStorage();
  }

  /// Get the current logged-in user
  static UserModel? getCurrentUser() {
    return _currentUser;
  }

  /// Check if user is logged in
  static bool isLoggedIn() {
    return _currentUser != null;
  }

  /// Clear the current user session (logout)
  static Future<void> clearSession() async {
    _currentUser = null;
    await _prefs?.remove(_userKey);
  }

  /// Save user to local storage
  static Future<void> _saveUserToStorage() async {
    if (_prefs != null && _currentUser != null) {
      final userJson = jsonEncode(_currentUser!.toJson());
      await _prefs!.setString(_userKey, userJson);
    }
  }

  /// Load user from local storage
  static Future<void> _loadUserFromStorage() async {
    if (_prefs != null) {
      final userJson = _prefs!.getString(_userKey);
      if (userJson != null && userJson.isNotEmpty) {
        try {
          final userData = jsonDecode(userJson) as Map<String, dynamic>;
          _currentUser = UserModel.fromJson(userData);
        } catch (e) {
          // If there's an error parsing the stored user, clear it
          await clearSession();
        }
      }
    }
  }

  /// Get user email for display
  static String getUserEmail() {
    return _currentUser?.userEmail ?? '';
  }

  /// Get user name for display
  static String getUserName() {
    return _currentUser?.userName ?? 'User';
  }

  /// Get user code
  static String getUserCode() {
    return _currentUser?.usercode ?? '';
  }

  /// Check if the stored session is still valid
  /// This can be extended to check token expiration, etc.
  static bool isSessionValid() {
    return _currentUser != null && _currentUser!.userEmail.isNotEmpty;
  }

  /// Force reload user from storage (useful after app restart)
  static Future<void> reloadUserFromStorage() async {
    await _loadUserFromStorage();
  }
}
