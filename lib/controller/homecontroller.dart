import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:doctors_app/screen/home.dart';
import 'package:get/get.dart';

class HomePagecontroller extends GetxController {
  int count = 0;
  List listpage = [DoctorsPage(), MyBookingsPage(), profil()];

  void changepage(Index) {
    count = Index;
    update();
  }
}
