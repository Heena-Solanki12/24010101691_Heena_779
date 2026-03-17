import 'package:shared_preferences/shared_preferences.dart';

class PreferenceServices{
  SharedPreferences? _preferences;

  Future<void> initPreferences() async {
    _preferences ??= await SharedPreferences.getInstance();
  }

  Future<void> saveToken(String token) async{
    await initPreferences();
    await _preferences!.setString('token', token);
  }

  Future<String> getToken() async{
    await initPreferences();
    return await _preferences!.getString('token') ?? '';
  }

}