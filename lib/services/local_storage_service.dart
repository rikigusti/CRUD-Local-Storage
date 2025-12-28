import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static const String key = "todos";

  static Future<List<String>> getTodos() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(key) ?? [];
  }

  static Future<void> saveTodos(List<String> todos) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(key, todos);
  }
}
