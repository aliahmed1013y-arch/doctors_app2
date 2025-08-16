import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class DoctorController extends GetxController {
  var doctors = <Map<String, dynamic>>[].obs; // جميع الأطباء
  var filteredDoctors = <Map<String, dynamic>>[].obs; // نتائج البحث

  var searchText = "".obs;

  @override
  void onInit() {
    super.onInit();
    fetchDoctors();
  }

  // جلب الأطباء من Firestore
  void fetchDoctors() async {
    var snapshot = await FirebaseFirestore.instance.collection('doctors').get();
    doctors.value = snapshot.docs.map((doc) => doc.data()).toList();
    filteredDoctors.assignAll(doctors);
  }

  // فلترة البحث
  void filterDoctors(String query) {
    searchText.value = query;
    if (query.isEmpty) {
      filteredDoctors.assignAll(doctors);
    } else {
      filteredDoctors.assignAll(
        doctors
            .where(
              (doctor) =>
                  doctor['name'].toString().toLowerCase().contains(
                    query.toLowerCase(),
                  ) ||
                  doctor['specialty'].toString().toLowerCase().contains(
                    query.toLowerCase(),
                  ),
            )
            .toList(),
      );
    }
  }
}
