// TODO Implement this library.
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:doctors_app/screen/home.dart';
import 'package:doctors_app/screen/forgetpassword.dart';
import 'package:doctors_app/screen/login.dart';
import 'package:doctors_app/sginup.dart';
import 'package:doctors_app/verycode.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class Forgetpassword extends StatefulWidget {
  const Forgetpassword({super.key});

  @override
  State<Forgetpassword> createState() => _nameState();
}

class _nameState extends State<Forgetpassword> {
  GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  TextEditingController email = TextEditingController();
  // TextEditingController password = TextEditingController();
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
                                    "22".tr,
                                    style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 40),
                                  Form(
                                    key: _formkey,
                                    child: TextFormField(
                                      validator: (Value) {
                                        if (Value == null || Value.isEmpty) {
                                          return " 18".tr;
                                        }
                                        if (!Value.contains('@')) {
                                          return "21".tr;
                                        }
                                        return null;
                                      },

                                      controller: email,
                                      keyboardType: TextInputType.emailAddress,
                                      decoration: InputDecoration(
                                        suffix: Icon(
                                          Icons.email_outlined,
                                          size: 19,
                                        ),
                                        label: Text(
                                          "5".tr,
                                          style: TextStyle(fontSize: 15),
                                        ),

                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(20),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  SizedBox(height: 20),
                                  MaterialButton(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadiusGeometry.all(
                                        Radius.circular(30),
                                      ),
                                    ),
                                    color: Color(0xff0d0899),
                                    onPressed: () async {
                                      if (_formkey.currentState!.validate()) {
                                        try {
                                          await FirebaseAuth.instance
                                              .sendPasswordResetEmail(
                                                email: email.text.trim(),
                                              );

                                          AwesomeDialog(
                                            context: context,
                                            dialogType: DialogType.success,
                                            title: 'تم الإرسال',
                                            desc:
                                                'تم إرسال رابط إعادة تعيين كلمة المرور إلى بريدك الإلكتروني.',
                                            btnOkOnPress: () {
                                              Get.to(() => Login());
                                            },
                                          ).show();
                                        } on FirebaseAuthException catch (e) {
                                          if (e.code == 'user-not-found') {
                                            AwesomeDialog(
                                              context: context,
                                              dialogType: DialogType.error,
                                              title: 'خطأ',
                                              desc: 'البريد غير مسجل.',
                                              btnOkOnPress: () {},
                                            ).show();
                                          } else {
                                            AwesomeDialog(
                                              context: context,
                                              dialogType: DialogType.error,
                                              title: 'حدث خطأ',
                                              desc:
                                                  e.message ??
                                                  'حدث خطأ غير معروف.',
                                              btnOkOnPress: () {},
                                            ).show();
                                          }
                                        }
                                      }
                                    },

                                    child: Text(
                                      "23".tr,
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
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
