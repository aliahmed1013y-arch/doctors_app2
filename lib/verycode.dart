import 'package:doctors_app/screen/home.dart';
import 'package:doctors_app/screen/login.dart';
import 'package:doctors_app/sginup.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class Verycode extends StatefulWidget {
  const Verycode({super.key});

  @override
  State<Verycode> createState() => _nameState();
}

class _nameState extends State<Verycode> {
  TextEditingController password = TextEditingController();
  TextEditingController email = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.white,
      //backgroundColor: Color(0xff0d0899),
      body: SafeArea(
        child: Center(
          child: Stack(
            children: [
              Column(
                children: [
                  // SizedBox(height: 23),
                  Expanded(
                    flex: 3,

                    child: Container(
                      height: double.maxFinite,
                      width: double.infinity,
                      color: Color(0xff0d0899),
                    ),
                  ),
                  Expanded(flex: 2, child: Container()),
                ],
              ),

              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,

                  children: [
                    // MediaQuery.of(context).viewInsets.bottom +20,
                    SizedBox(
                      height: 450,
                      width: 320,
                      child: Card(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            Container(
                              padding: EdgeInsets.all(15),
                              child: Column(
                                children: [
                                  Text(
                                    "24".tr,
                                    style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 40),
                                  OtpTextField(
                                    numberOfFields: 5,
                                    borderColor: Color(0xFF512DA8),
                                    //set to true to show as box or false to show as dash
                                    showFieldAsBox: true,
                                    //runs when a code is typed in
                                    onCodeChanged: (String code) {
                                      //handle validation or checks here
                                    },
                                    //runs when every textfield is filled
                                    onSubmit:
                                        (
                                          String verificationCode,
                                        ) {}, // end onSubmit
                                  ),
                                  // SizedBox(height: 20),
                                  // MaterialButton(
                                  //   shape: RoundedRectangleBorder(
                                  //     borderRadius: BorderRadiusGeometry.all(
                                  //       Radius.circular(30),
                                  //     ),
                                  //   ),
                                  //   color: Color(0xff0d0899),
                                  //   onPressed: () {
                                  //     Get.to(Login());
                                  //   },
                                  //   child: Text(
                                  //     "check",
                                  //     style: TextStyle(color: Colors.white),
                                  //   ),
                                  // ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SingleChildScrollView(child: SizedBox(height: 30)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
