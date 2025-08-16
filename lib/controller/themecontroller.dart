import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Themecontroller extends GetxController {
  late SharedPreferences sharedPreferences;
  RxBool isDarkMode = false.obs;

  // static var isdark;
  ThemeMode get Theme => isDarkMode.value ? ThemeMode.dark : ThemeMode.light;
  Future<Themecontroller> Init() async {
    sharedPreferences = await SharedPreferences.getInstance();
    isDarkMode.value = sharedPreferences.getBool('isDarkMode') ?? false;
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
    return this;
  }

  void apptheme() async {
    isDarkMode.value = !isDarkMode.value;
    final sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setBool('isDarkMode', isDarkMode.value);
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
  }

  @override
  void onInit() {
    super.onInit();
    Init();
  }

  ThemeMode get theme => isDarkMode.value ? ThemeMode.dark : ThemeMode.light;
}
