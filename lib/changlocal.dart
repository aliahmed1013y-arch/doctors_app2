import 'package:doctors_app/services.dart';
import 'package:flutter/painting.dart';
import 'package:get/get.dart';

class localcontroller extends GetxController {
  Locale? language;
  Myservices myservices = Get.find();

  changelang(String langcode) {
    Locale locale = Locale(langcode);
    myservices.sharedPreferences.setString("lang", langcode);
    Get.updateLocale(locale);
  }

  @override
  void onInit() {
    String? sharedpreflang = myservices.sharedPreferences.getString("lang");
    if (sharedpreflang == "ar") {
      language = Locale("ar");
    } else if (sharedpreflang == "en") {
      language = Locale("en");
    } else {
      language = Locale(Get.deviceLocale!.languageCode);
    }
    super.onInit();
  }
}
