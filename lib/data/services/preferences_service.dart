import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  static PreferencesService? _instance;
  static SharedPreferences? _preferences;

  PreferencesService._();

  static PreferencesService get instance {
    _instance ??= PreferencesService._();
    return _instance!;
  }

  Future<void> init() async {
    _preferences ??= await SharedPreferences.getInstance();
  }

  // User name
  static const String _keyUserName = 'user_name';
  
  String getUserName() {
    return _preferences?.getString(_keyUserName) ?? 'User';
  }

  Future<void> setUserName(String name) async {
    await _preferences?.setString(_keyUserName, name);
  }

  // Theme mode (for future use)
  static const String _keyThemeMode = 'theme_mode';
  
  bool isDarkMode() {
    return _preferences?.getBool(_keyThemeMode) ?? false;
  }

  Future<void> setDarkMode(bool isDark) async {
    await _preferences?.setBool(_keyThemeMode, isDark);
  }
}
