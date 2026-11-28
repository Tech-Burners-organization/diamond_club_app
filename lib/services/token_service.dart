/*
import 'package:get_storage/get_storage.dart';
import 'dart:convert';

class TokenService {
  static final _storage = GetStorage();
  static const _accessTokenKey = 'access_token';
  static const _refreshTokenKey = 'refresh_token';

  // Save access token
  static Future<void> saveAccessToken(String token) async {
    try {
      // Clean token: remove any whitespace or invalid characters
      String cleanToken = token.trim();

      // Validate JWT format
      if (!_isValidJWT(cleanToken)) {
        throw Exception('Invalid JWT token format');
      }

      await _storage.write(_accessTokenKey, cleanToken);
      print('✓ Access token saved successfully');
    } catch (e) {
      print('✗ ERROR saving access token: $e');
      rethrow;
    }
  }

  // Get access token
  static String? getAccessToken() {
    try {
      final token = _storage.read(_accessTokenKey);

      if (token == null || token is! String || token.isEmpty) {
        return null;
      }

      String cleanToken = token.trim();

      if (!_isValidJWT(cleanToken)) {
        print('⚠ Invalid JWT token in storage');
        return null;
      }

      return cleanToken;
    } catch (e) {
      print('✗ ERROR reading access token: $e');
      return null;
    }
  }

  // Save refresh token
  static Future<void> saveRefreshToken(String token) async {
    try {
      String cleanToken = token.trim();
      await _storage.write(_refreshTokenKey, cleanToken);
      print('✓ Refresh token saved successfully');
    } catch (e) {
      print('✗ ERROR saving refresh token: $e');
    }
  }

// Get refresh token
  static String? getRefreshToken() {
    try {
      final token = _storage.read(_refreshTokenKey);
      if (token == null || token is! String || token.isEmpty) return null;
      return token.trim();
    } catch (e) {
      print('✗ ERROR reading refresh token: $e');
      return null;
    }
  }

  // JWT validation
  static bool _isValidJWT(String token) {
    // Must have exactly 2 dots (3 parts)
    final dotCount = '.'.allMatches(token).length;
    if (dotCount != 2) return false;

    // Split into parts
    final parts = token.split('.');
    if (parts.length != 3) return false;

    // Check each part is valid base64url
    final base64UrlPattern = RegExp(r'^[A-Za-z0-9\-_]+$');
    for (var part in parts) {
      if (part.isEmpty || !base64UrlPattern.hasMatch(part)) {
        return false;
      }
    }

    return true;
  }

  // Decode JWT payload
  static Map<String, dynamic>? decodeToken(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return null;

      // Decode payload (second part)
      String payload = parts[1];

      // Add padding if needed
      while (payload.length % 4 != 0) {
        payload += '=';
      }

      // base64url to base64 convert
      payload = payload.replaceAll('-', '+').replaceAll('_', '/');

      final decoded = utf8.decode(base64.decode(payload));
      return jsonDecode(decoded);
    } catch (e) {
      print('Error decoding token: $e');
      return null;
    }
  }

  // Check if token is expired
  static bool isTokenExpired() {
    final token = getAccessToken();
    if (token == null) return true;

    final decoded = decodeToken(token);
    if (decoded == null) return true;

    final exp = decoded['exp'];
    if (exp == null) return true;

    final expiry = DateTime.fromMillisecondsSinceEpoch(exp * 1000);
    return DateTime.now().isAfter(expiry);
  }

  // Check if user logged in
  static bool isLoggedIn() {
    final token = getAccessToken();
    if (token == null || token.isEmpty) return false;
    if (!_isValidJWT(token)) return false;
    if (isTokenExpired()) return false;
    return true;
  }

  // Check if token exists
  static bool hasToken() {
    final token = getAccessToken();
    return token != null && token.isNotEmpty;
  }

  // Clear token (logout)
  // Clear token (logout) - দুটোই clear করবে
  static void clearToken() {
    _storage.remove(_accessTokenKey);
    _storage.remove(_refreshTokenKey);
    print('✓ All tokens cleared');
  }

  // Logout
  static Future<void> logout() async {
    clearToken();
  }
}*/
