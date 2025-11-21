import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SavedToken{
  static const _storage= FlutterSecureStorage();
  static const String _tokenKey= 'supabase_access_token';
  static const String _refreshTokenKey = 'supabase_refresh_token';

  /// Save token
  static Future<void> saveToken(String token,String? refreshToken)async{
    await _storage.write(key: _tokenKey, value: token);
    if (refreshToken != null) {
      await _storage.write(key: _refreshTokenKey, value: refreshToken);
    }
  }

/// Retrieve token securely
  static Future<String?>getToken()async{
    return await _storage.read(key: _tokenKey);
  }


  static Future<String?> getRefreshToken() async {
    return await _storage.read(key: _refreshTokenKey);
  }
  /// Check if token exists
  static Future<bool> hasToken() async {
    final token = await _storage.read(key: _tokenKey);
    return token != null && token.isNotEmpty;
  }

  /// Delete token
  static Future<void> deleteToken()async{
    await _storage.delete(key: _tokenKey);
    await _storage.delete(key: _refreshTokenKey);
  }
}