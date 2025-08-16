import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DoctorsController extends GetxController {
  // قائمة الأطباء (مراقبة RxList)
  var doctors = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchDoctors();
  }

  void fetchDoctors() {
    FirebaseFirestore.instance.collection('doctors').snapshots().listen((
      snapshot,
    ) {
      doctors.value = snapshot.docs.map((doc) {
        var data = doc.data();
        data['id'] = doc.id; // لو حبيت تستخدم الـ id
        return data;
      }).toList();
    });
  }
}
