import 'package:doctors_app/changlocal.dart';
import 'package:doctors_app/controller/themecontroller.dart';
import 'package:doctors_app/language.dart';
import 'package:doctors_app/screen/home.dart';
import 'package:doctors_app/screen/login.dart';
import 'package:doctors_app/services.dart';
import 'package:doctors_app/sginup.dart';
import 'package:doctors_app/translation.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('ar', null);
  await Firebase.initializeApp();

  await FirebaseAppCheck.instance.activate(
    androidProvider: AndroidProvider.debug,
  );

  Myservices myservices = Myservices();
  await myservices.init();
  Get.put(myservices);
  await Get.putAsync(() => Themecontroller().Init());
  final themecontroller = Get.put(Themecontroller());
  // await themecontroller.loadTheme();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      if (user == null) {
        print('User is currently signed out!');
      } else {
        print('User is signed in!');
      }
    });
    super.initState();
  }

  final Themecontroller themecontroller = Get.find();
  @override
  Widget build(BuildContext context) {
    localcontroller controller = Get.put(localcontroller());
    return Obx(
      () => GetMaterialApp(
        translations: mytranslation(),
        locale: controller.language,
        theme: ThemeData.light(),
        darkTheme: ThemeData.dark(),
        themeMode: themecontroller.Theme,
        debugShowCheckedModeBanner: false,
        home: Language(),
      ),
    );
  }
}
