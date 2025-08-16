import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:doctors_app/mmmm/DoctorHomePage.dart';
import 'package:doctors_app/mmmm/HomePage.dart';
import 'package:doctors_app/screen/forgetpassword.dart';
import 'package:doctors_app/screen/home.dart' hide HomePage;
import 'package:doctors_app/screen/password.dart';
import 'package:doctors_app/sginup.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class Login extends StatefulWidget {
  Login({super.key});

  @override
  State<Login> createState() => _nameState();
}

class _nameState extends State<Login> {
  bool show = true;
  void a() {
    show = !show;
  }

  GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  TextEditingController password = TextEditingController();
  TextEditingController email = TextEditingController();
  String selectedRole = 'doctor';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.white,
      //backgroundColor: Color(0xff0d0899),
      body: Form(
        key: _formkey,
        child: SafeArea(
          child: Center(
            child: Stack(
              children: [
                Column(
                  children: [
                    Expanded(
                      flex: 2,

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
                  child: SingleChildScrollView(
                    child: Column(
                      // mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.end,
                      // crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: 50),
                        // MediaQuery.of(context).viewInsets.bottom +20,
                        Container(
                          height: 600,
                          width: 320,
                          child: Card(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: EdgeInsets.all(15),
                                  child: Column(
                                    children: [
                                      DropdownButtonFormField<String>(
                                        value: selectedRole,
                                        decoration: const InputDecoration(
                                          labelText: "اختر نوع الدخول",
                                          border: OutlineInputBorder(),
                                        ),
                                        items: const [
                                          DropdownMenuItem(
                                            value: 'doctor',
                                            child: Text("طبيب"),
                                          ),
                                          DropdownMenuItem(
                                            value: 'patient',
                                            child: Text("مريض"),
                                          ),
                                        ],
                                        onChanged: (value) {
                                          setState(() {
                                            selectedRole = value!;
                                          });
                                        },
                                      ),
                                      const SizedBox(height: 20),

                                      Text(
                                        "7".tr,
                                        style: TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 40),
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
                                        keyboardType:
                                            TextInputType.emailAddress,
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
                                        obscureText: show,
                                        decoration: InputDecoration(
                                          suffix: InkWell(
                                            onTap: () {
                                              setState(() {
                                                a();
                                              });
                                            },
                                            child: Icon(
                                              Icons.remove_red_eye,
                                              size: 20,
                                            ),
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
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,

                                        children: [
                                          InkWell(
                                            onTap: () {
                                              Get.to(Forgetpassword());
                                            },
                                            child: Text("8".tr),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 20),
                                      MaterialButton(
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadiusGeometry.all(
                                                Radius.circular(30),
                                              ),
                                        ),
                                        color: Color(0xff0d0899),

                                        onPressed: () async {
                                          if (_formkey.currentState!
                                              .validate()) {
                                            try {
                                              final credential =
                                                  await FirebaseAuth.instance
                                                      .signInWithEmailAndPassword(
                                                        email: email.text
                                                            .trim(),
                                                        password: password.text,
                                                      );

                                              await credential.user?.reload();
                                              final user = FirebaseAuth
                                                  .instance
                                                  .currentUser;

                                              if (user != null &&
                                                  user.emailVerified) {
                                                // final doc =
                                                //     await FirebaseFirestore
                                                //         .instance
                                                //         .collection(
                                                //           selectedRole ==
                                                //                   'doctor'
                                                //               ? 'doctors'
                                                //               : 'patients',
                                                //         )
                                                //         .doc(user.uid)
                                                //         .get();

                                                // if (!doc.exists) {
                                                //   // ❌ المستخدم حاول يدخل بدور غير صحيح
                                                //   AwesomeDialog(
                                                //     context: context,
                                                //     dialogType:
                                                //         DialogType.error,
                                                //     title:
                                                //         "خطأ في تسجيل الدخول",
                                                //     desc:
                                                //         "هذا الحساب غير مسجل كـ ${selectedRole == 'doctor' ? 'طبيب' : 'مريض'}.",
                                                //     btnOkOnPress: () async {
                                                //       await FirebaseAuth
                                                //           .instance
                                                //           .signOut();
                                                //     },
                                                //   ).show();
                                                //   return;
                                                // }

                                                AwesomeDialog(
                                                  context: context,
                                                  dialogType:
                                                      DialogType.success,
                                                  title: "نجاح",
                                                  desc: "تم تسجيل الدخول بنجاح",
                                                  btnOkOnPress: () {
                                                    if (selectedRole ==
                                                        'doctor') {
                                                      Get.to(
                                                        () => DoctorHomePage(),
                                                      );
                                                    } else {
                                                      Get.to(() => Home());
                                                    }
                                                  },
                                                ).show();
                                              } else {
                                                await user
                                                    ?.sendEmailVerification();
                                                AwesomeDialog(
                                                  context: context,
                                                  dialogType:
                                                      DialogType.warning,
                                                  title: "البريد غير مفعل",
                                                  desc:
                                                      "تم إرسال رابط التفعيل مرة أخرى، يرجى التفعيل.",
                                                  btnOkOnPress: () {},
                                                ).show();
                                              }
                                            } on FirebaseAuthException catch (
                                              e
                                            ) {
                                              print(
                                                "Firebase error code: ${e.code}",
                                              );
                                              print(
                                                "Firebase error message: ${e.message}",
                                              );

                                              if (e.code == 'user-not-found') {
                                                AwesomeDialog(
                                                  context: context,
                                                  dialogType: DialogType.error,
                                                  title: 'خطأ',
                                                  desc: 'البريد غير مسجل.',
                                                  btnOkOnPress: () {},
                                                ).show();
                                              } else if (e.code ==
                                                  'wrong-password') {
                                                AwesomeDialog(
                                                  context: context,
                                                  dialogType: DialogType.error,
                                                  title: 'خطأ',
                                                  desc:
                                                      'كلمة المرور غير صحيحة.',
                                                  btnOkOnPress: () {},
                                                ).show();
                                              } else if (e.code ==
                                                  'invalid-credential') {
                                                AwesomeDialog(
                                                  context: context,
                                                  dialogType: DialogType.error,
                                                  title: 'خطأ',
                                                  desc:
                                                      'بيانات تسجيل الدخول غير صحيحة أو منتهية الصلاحية.',
                                                  btnOkOnPress: () {},
                                                ).show();
                                              } else {
                                                AwesomeDialog(
                                                  context: context,
                                                  dialogType: DialogType.error,
                                                  title: 'خطأ غير متوقع',
                                                  desc:
                                                      e.message ??
                                                      'حدث خطأ غير معروف.',
                                                  btnOkOnPress: () {},
                                                ).show();
                                              }
                                            }
                                          }
                                        },

                                        // --------------------------------------------------------------------------------------------------------------
                                        // onPressed: () async {
                                        //   if (_formkey.currentState!
                                        //       .validate()) {
                                        //     try {
                                        //       final credential =
                                        //           await FirebaseAuth.instance
                                        //               .signInWithEmailAndPassword(
                                        //                 email: email.text,
                                        //                 password: password.text,
                                        //               );
                                        //       Get.to(Home());
                                        //     } on FirebaseAuthException catch (
                                        //       e
                                        //     ) {
                                        //       if (e.code == 'user-not-found') {
                                        //         AwesomeDialog(
                                        //           context: context,
                                        //           dialogType: DialogType.error,
                                        //           animType: AnimType.rightSlide,
                                        //           title: 'Error',
                                        //           desc:
                                        //               'No user found for that email.',
                                        //           btnOkOnPress: () {},
                                        //         )..show();
                                        //       } else if (e.code ==
                                        //           'wrong-password') {
                                        //         AwesomeDialog(
                                        //           context: context,
                                        //           dialogType: DialogType.error,
                                        //           animType: AnimType.rightSlide,
                                        //           title: 'Error',
                                        //           desc:
                                        //               'Wrong password provided for that user.',
                                        //           btnOkOnPress: () {},
                                        //         )..show();
                                        //       }
                                        //       //  else {
                                        //       //   AwesomeDialog(
                                        //       //     context: context,
                                        //       //     dialogType: DialogType.error,
                                        //       //     title: 'Error',
                                        //       //     desc:
                                        //       //         e.message ??
                                        //       //         'An error occurred',
                                        //       //     btnOkOnPress: () {},
                                        //       //   ).show();
                                        //       // }
                                        //     }
                                        //   }
                                        // },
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
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(width: 4),
                            InkWell(
                              onTap: () {
                                Get.off(Sginup());
                              },
                              child: Text(
                                "9".tr,
                                style: TextStyle(
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                          ],
                        ),

                        SingleChildScrollView(child: SizedBox(height: 30)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
