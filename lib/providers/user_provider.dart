import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'database_providers.dart';

// User name state
final userNameProvider = StateNotifierProvider<UserNameNotifier, String>((ref) {
  final prefs = ref.watch(preferencesServiceProvider);
  return UserNameNotifier(prefs);
});

class UserNameNotifier extends StateNotifier<String> {
  final dynamic _preferencesService;

  UserNameNotifier(this._preferencesService) : super(_preferencesService.getUserName());

  Future<void> setUserName(String name) async {
    await _preferencesService.setUserName(name);
    state = name;
  }

  void refresh() {
    state = _preferencesService.getUserName();
  }
}
