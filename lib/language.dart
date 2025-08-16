import 'package:doctors_app/changlocal.dart';
import 'package:doctors_app/controller/themecontroller.dart';
import 'package:doctors_app/screen/login.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';

class Language extends GetView<localcontroller> {
  Language({super.key});
  final themeController = Get.find<Themecontroller>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              child: Obx(
                () => SwitchListTile(
                  value: themeController.isDarkMode.value,
                  onChanged: (_) => themeController.apptheme(),
                ),
              ),
            ),
            Text(
              "1".tr,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            SizedBox(height: 20),
            Container(
              width: double.infinity,
              child: MaterialButton(
                color: Color(0xff0d0899),
                textColor: Colors.white,
                onPressed: () {
                  controller.changelang("ar");
                  Get.off(Login());
                },
                child: Text("2".tr),
              ),
            ),
            SizedBox(height: 10),
            Container(
              width: double.infinity,
              child: MaterialButton(
                color: Color(0xff0d0899),
                textColor: Colors.white,
                onPressed: () {
                  controller.changelang("en");
                  Get.off(Login());
                },
                child: Text("3".tr),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
