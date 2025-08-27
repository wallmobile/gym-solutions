import 'package:shared_preferences/shared_preferences.dart';

void saveStringToSharedPreferences(String key, String value) async
{
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString(key, value);
}

Future<String?> retrieveStringFromSharedPreferences(String key) async {
  final prefs = await SharedPreferences.getInstance();
  String? values;
  if(prefs.containsKey(key)) {
    values = prefs.getString(key);
    return values;
  } else {
    return "";
  }
}

Future saveBoolToSharedPreferences(String key, bool value) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool(key, value);
}

Future<bool?> retrieveBoolFromSharedPreferences(String key,{bool defaultValue = false}) async {
  final prefs = await SharedPreferences.getInstance();
  bool? values;
  if(prefs.containsKey(key)) {
    values = prefs.getBool(key);
    return values;
  } else {
    return defaultValue;
  }
}

Future<bool> clearAllData() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.clear();
}

Future<bool> checkIfKeyExists(String key) async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.containsKey(key);
}