import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

/// Service class to handle local storage operations using SharedPreferences
class LocalStorageService {
  // Keys for storing data
  static const String _keyUsers = 'users';
  static const String _keyCurrentUser = 'current_user';
  static const String _keyIsLoggedIn = 'is_logged_in';

  // Singleton instance
  static LocalStorageService? _instance;
  static SharedPreferences? _prefs;

  // Private constructor
  LocalStorageService._();

  // Get singleton instance
  static Future<LocalStorageService> getInstance() async {
    if (_instance == null) {
      _instance = LocalStorageService._();
    }
    _prefs ??= await SharedPreferences.getInstance();
    return _instance!;
  }

  /// Save a new user (sign up)
  /// Returns true if user was created successfully, false if email already exists
  Future<bool> signUp(User user) async {
    try {
      // Get all existing users
      final users = await getAllUsers();

      // Check if email already exists
      if (users.any((u) => u.email == user.email)) {
        return false; // Email already exists
      }

      // Add new user
      users.add(user);

      // Save updated users list
      await _saveUsers(users);
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Sign in a user
  /// Returns true if credentials are correct, false otherwise
  Future<bool> signIn(String email, String password) async {
    try {
      final users = await getAllUsers();

      // Find user with matching email and password
      final user = users.firstWhere(
        (u) => u.email == email && u.password == password,
        orElse: () => User(email: '', password: ''),
      );

      if (user.email.isEmpty) {
        return false; // User not found or wrong password
      }

      // Save current user and login status
      await _prefs!.setString(_keyCurrentUser, json.encode(user.toJson()));
      await _prefs!.setBool(_keyIsLoggedIn, true);
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Sign out current user
  Future<void> signOut() async {
    await _prefs!.remove(_keyCurrentUser);
    await _prefs!.setBool(_keyIsLoggedIn, false);
  }

  /// Get current logged in user
  User? getCurrentUser() {
    try {
      final userJson = _prefs!.getString(_keyCurrentUser);
      if (userJson == null) return null;
      final userMap = json.decode(userJson) as Map<String, dynamic>;
      return User.fromJson(userMap);
    } catch (e) {
      return null;
    }
  }

  /// Check if user is logged in
  bool isLoggedIn() {
    return _prefs!.getBool(_keyIsLoggedIn) ?? false;
  }

  /// Get all registered users
  Future<List<User>> getAllUsers() async {
    try {
      final usersJson = _prefs!.getString(_keyUsers);
      if (usersJson == null) return [];

      final List<dynamic> usersList = json.decode(usersJson) as List<dynamic>;
      return usersList
          .map((userMap) => User.fromJson(userMap as Map<String, dynamic>))
          .toList();
    } catch (e) {
      return [];
    }
  }

  /// Save users list to storage
  Future<void> _saveUsers(List<User> users) async {
    final usersJson = json.encode(
      users.map((user) => user.toJson()).toList(),
    );
    await _prefs!.setString(_keyUsers, usersJson);
  }
}

