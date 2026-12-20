import 'package:shared_preferences/shared_preferences.dart';

import '../errors/app_failure.dart';
import 'local_storage.dart';

final class SharedPreferencesLocalStorage implements LocalStorage {
  SharedPreferencesLocalStorage([SharedPreferencesAsync? preferences])
    : _preferences = preferences ?? SharedPreferencesAsync();

  final SharedPreferencesAsync _preferences;

  @override
  Future<bool> readBool(String key) async {
    try {
      return await _preferences.getBool(key) ?? false;
    } catch (error) {
      throw StorageFailure('Could not read local setting: $key', cause: error);
    }
  }

  @override
  Future<String?> readString(String key) async {
    try {
      return await _preferences.getString(key);
    } catch (error) {
      throw StorageFailure('Could not read local value: $key', cause: error);
    }
  }

  @override
  Future<void> writeBool(String key, bool value) async {
    try {
      await _preferences.setBool(key, value);
    } catch (error) {
      throw StorageFailure('Could not save local setting: $key', cause: error);
    }
  }

  @override
  Future<void> writeString(String key, String value) async {
    try {
      await _preferences.setString(key, value);
    } catch (error) {
      throw StorageFailure('Could not save local value: $key', cause: error);
    }
  }

  @override
  Future<void> remove(String key) async {
    try {
      await _preferences.remove(key);
    } catch (error) {
      throw StorageFailure('Could not remove local value: $key', cause: error);
    }
  }

  @override
  Future<void> clear() async {
    try {
      await _preferences.clear();
    } catch (error) {
      throw StorageFailure('Could not clear local storage', cause: error);
    }
  }
}
