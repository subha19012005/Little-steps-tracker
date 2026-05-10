import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {

  // Save List
  static Future<void> saveList(
    String key,
    List<Map<String, dynamic>> list,
  ) async {

    final prefs =
        await SharedPreferences.getInstance();

    String data = jsonEncode(list);

    await prefs.setString(key, data);
  }

  // Load List
  static Future<List<Map<String, dynamic>>> loadList(
    String key,
  ) async {

    final prefs =
        await SharedPreferences.getInstance();

    String? data = prefs.getString(key);

    if (data == null) {
      return [];
    }

    List decoded = jsonDecode(data);

    return decoded
        .map(
          (item) =>
              Map<String, dynamic>.from(item),
        )
        .toList();
  }
}