import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:doctors_app/screen/home.dart';
import 'package:doctors_app/screen/login.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';

class Sginup extends StatelessWidget {
  Sginup({super.key});
  GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  TextEditingController password = TextEditingController();
  TextEditingController confirm_password = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController frist_name = TextEditingController();
  TextEditingController last_name = TextEditingController();
  TextEditingController phone = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formkey,
        child: Center(
          child: Stack(
            children: [
              Column(
                children: [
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
                child: Container(
                  padding: EdgeInsets.all(20),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,

                      children: [
                        Card(
                          color: Color.fromARGB(255, 240, 238, 238),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              Container(
                                padding: EdgeInsets.all(15),
                                child: Column(
                                  children: [
                                    Text(
                                      "14".tr,
                                      style: TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: 40),
                                    SingleChildScrollView(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          TextFormField(
                                            validator: (Value) {
                                              if (Value == null ||
                                                  Value.isEmpty) {
                                                return "15".tr;
                                              }
                                              return null;
                                            },

                                            controller: frist_name,
                                            keyboardType: TextInputType.name,
                                            decoration: InputDecoration(
                                              suffix: Icon(
                                                Icons.person,
                                                size: 19,
                                              ),
                                              label: Text(
                                                "10".tr,
                                                style: TextStyle(fontSize: 15),
                                              ),

                                              border: OutlineInputBorder(
                                                borderRadius: BorderRadius.all(
                                                  Radius.circular(20),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    TextFormField(
                                      validator: (Value) {
                                        if (Value == null || Value.isEmpty) {
                                          return "15".tr;
                                        }
                                        return null;
                                      },

                                      controller: last_name,
                                      keyboardType: TextInputType.name,
                                      decoration: InputDecoration(
                                        suffix: Icon(Icons.person, size: 19),
                                        label: Text(
                                          "11".tr,
                                          style: TextStyle(fontSize: 15),
                                        ),

                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(20),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    TextFormField(
                                      validator: (Value) {
                                        if (Value == null || Value.isEmpty) {
                                          return "16".tr;
                                        }
                                        if (Value.length < 6) {
                                          return "19".tr;
                                        }
                                        return null;
                                      },

                                      controller: password,
                                      keyboardType: TextInputType.text,
                                      decoration: InputDecoration(
                                        suffix: Icon(
                                          Icons.remove_red_eye,
                                          size: 19,
                                        ),
                                        label: Text(
                                          "6".tr,
                                          style: TextStyle(fontSize: 15),
                                        ),

                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(20),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    TextFormField(
                                      validator: (Value) {
                                        if (Value != password.text) {
                                          return "كلمتا المرور غير متطابقتين";
                                        }
                                        return null;
                                      },
                                      controller: confirm_password,
                                      keyboardType: TextInputType.text,
                                      decoration: InputDecoration(
                                        suffix: Icon(
                                          Icons.remove_red_eye,
                                          size: 19,
                                        ),
                                        label: Text(
                                          "12".tr,
                                          style: TextStyle(fontSize: 15),
                                        ),

                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(20),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    TextFormField(
                                      validator: (Value) {
                                        if (Value == null || Value.isEmpty) {
                                          return "17".tr;
                                        }
                                        if (Value.length > 9) {
                                          return "20".tr;
                                        }
                                        return null;
                                      },
                                      controller: phone,
                                      keyboardType: TextInputType.phone,
                                      decoration: InputDecoration(
                                        suffix: Icon(Icons.phone, size: 19),
                                        label: Text(
                                          "13".tr,
                                          style: TextStyle(fontSize: 15),
                                        ),

                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(20),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    TextFormField(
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
                                    SizedBox(height: 10),

                                    SizedBox(height: 20),
                                    MaterialButton(
                                      shape: RoundedRectangleBorder(),
                                      color: Color(0xff0d0899),
                                      onPressed: () async {
                                        if (_formkey.currentState!.validate()) {
                                          try {
                                            UserCredential
                                            userCredential = await FirebaseAuth
                                                .instance
                                                .createUserWithEmailAndPassword(
                                                  email: email.text,
                                                  password: password.text,
                                                );
                                            if (!userCredential
                                                .user!
                                                .emailVerified) {
                                              await userCredential.user!
                                                  .sendEmailVerification();

                                              // تنبيه للمستخدم
                                              AwesomeDialog(
                                                context: context,
                                                dialogType: DialogType.success,

                                                title: "تأكيد البريد",
                                                desc:
                                                    "تم إرسال رسالة تحقق إلى بريدك الإلكتروني. يرجى التحقق.",
                                                btnOkOnPress: () {
                                                  Get.to(Login());
                                                },
                                              ).show();
                                            }
                                          } on FirebaseAuthException catch (e) {
                                            if (e.code == 'weak-password') {
                                              AwesomeDialog(
                                                context: context,
                                                dialogType: DialogType.error,

                                                title: "خطأ",
                                                desc: "كلمة المرور ضعيفة",
                                                btnOkOnPress: () {},
                                              ).show();

                                              print(
                                                '=======================================================The password provided is too weak.',
                                              );
                                            } else if (e.code ==
                                                'email-already-in-use') {
                                              AwesomeDialog(
                                                context: context,
                                                dialogType: DialogType.error,

                                                title: "خطأ",
                                                desc: " البريد موجود من قبل",
                                                btnOkOnPress: () {},
                                              ).show();

                                              print(
                                                '==============================================The account already exists for that email.',
                                              );
                                            }
                                          } catch (e) {
                                            print(
                                              "============================================$e",
                                            );
                                          }
                                        }
                                      },
                                      child: Text(
                                        "4".tr,
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    ),
                                    SizedBox(height: 2),
                                    Divider(),
                                    Text(
                                      "OR",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(),
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        IconButton(
                                          onPressed: () {},
                                          icon: Icon(
                                            Icons.facebook_rounded,
                                            size: 40,
                                          ),
                                        ),
                                        IconButton(
                                          onPressed: () {},
                                          icon: Icon(Icons.email, size: 40),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 30),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
