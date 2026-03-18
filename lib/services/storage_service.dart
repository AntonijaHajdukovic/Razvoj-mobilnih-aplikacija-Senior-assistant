import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_data.dart';

class StorageService {

  static SharedPreferences? _prefs;
  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  static SharedPreferences get _instance {
    if (_prefs == null) {
      throw Exception("StorageService nije inicijaliziran. Pozovi StorageService.init() u main.dart");
    }
    return _prefs!;
  }

  static Future<void> saveUserData(UserData userData) async {
    final prefs = _instance;

    if (userData.age != null) {
      await prefs.setString('age', userData.age!);
    }

    await prefs.setString('gender', userData.gender ?? '');

    await prefs.setBool('morning', userData.takesMorningPill);
    await prefs.setBool('afternoon', userData.takesAfternoonPill);
    await prefs.setBool('evening', userData.takesEveningPill);

    await prefs.setBool('activity', userData.wantsActivityTips);
    await prefs.setBool('food', userData.wantsFoodTips);
    await prefs.setBool('free', userData.wantsFreeTimeTips);
  }

  static Future<UserData?> loadUserData() async {
    final prefs = _instance;

    String? age = prefs.getString('age');

    if (age == null || age.isEmpty) {
      return null;
    }

    UserData data = UserData();

    data.age = age;
    data.gender = prefs.getString('gender');

    data.takesMorningPill = prefs.getBool('morning') ?? false;
    data.takesAfternoonPill = prefs.getBool('afternoon') ?? false;
    data.takesEveningPill = prefs.getBool('evening') ?? false;

    data.wantsActivityTips = prefs.getBool('activity') ?? false;
    data.wantsFoodTips = prefs.getBool('food') ?? false;
    data.wantsFreeTimeTips = prefs.getBool('free') ?? false;

    return data;
  }

  static Future<void> clearUserData() async {
    final prefs = _instance;
    await prefs.clear();
  }
}