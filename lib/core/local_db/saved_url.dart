import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SavedUrl {
  static const _storage = FlutterSecureStorage();
  static const String _urlKey = 'saved_web_url';

  static Future<void> saveUrl(String url) async {
    await _storage.write(key: _urlKey, value: url);
  }

  static Future<String?> getUrl() async {
    return await _storage.read(key: _urlKey);
  }

  static Future<void> deleteUrl() async {
    await _storage.delete(key: _urlKey);
  }
}
