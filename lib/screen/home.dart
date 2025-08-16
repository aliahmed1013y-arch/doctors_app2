import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:doctors_app/controller/homecontroller.dart';
import 'package:doctors_app/mmmm/AddDoctorPage.dart';
import 'package:doctors_app/mmmm/DoctorDetailPage.dart';
import 'package:doctors_app/mmmm/MyBookingsPage%20.dart';
import 'package:doctors_app/screen/login.dart';
import 'package:doctors_app/sginup.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/route_manager.dart';

class Home extends StatefulWidget {
  Home({super.key});
  bool aa = false;
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int selectindex = 0;

  HomePagecontroller controller = Get.put(HomePagecontroller());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectindex,
        onTap: (index) {
          controller.changepage(index);
          controller.changepage(index);
          setState(() {
            selectindex = index;

            // if (selectindex == 1) {}

            // if (selectindex == 0) {}
            // selectindex = index;
            // if (selectindex == 2) {}
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "HomePage"),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today, color: Colors.orange),
            label: "حجوزاتي",
            backgroundColor: Colors.orange,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_2_outlined),
            label: "profil",
          ),
        ],
      ),

      // appBar: AppBar(
      //   backgroundColor: Colors.blue,
      //   // iconTheme: IconThemeData(color: Colors.amber, size: 20),
      // ),
      body: controller.listpage.elementAt(controller.count),

      // controller.listpage.elementAt(controller.count),
    );
  }
}

// استدعي صفحة التفاصيل هنا (تأكد من استيرادها)
// import 'doctor_detail_page.dart';

class DoctorsPage extends StatefulWidget {
  const DoctorsPage({super.key});

  @override
  State<DoctorsPage> createState() => _DoctorsPageState();
}

class _DoctorsPageState extends State<DoctorsPage> {
  String? selectedSpecialty;

  final List<Map<String, dynamic>> specialties = [
    {'name': 'الكل', 'icon': Icons.all_inclusive},
    {'name': 'طب عام', 'icon': Icons.local_hospital},
    {'name': 'أسنان', 'icon': Icons.medical_services},
    {'name': 'عيون', 'icon': Icons.remove_red_eye},
    {'name': 'جلدية', 'icon': Icons.healing},
    {'name': 'عظام', 'icon': Icons.accessibility_new},
    {'name': 'أطفال', 'icon': Icons.child_care},
  ];

  @override
  Widget build(BuildContext context) {
    Query doctorsQuery = FirebaseFirestore.instance.collection('doctors');

    if (selectedSpecialty != null && selectedSpecialty != 'الكل') {
      doctorsQuery = doctorsQuery.where(
        'specialty',
        isEqualTo: selectedSpecialty,
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("الأطباء")),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 100,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: specialties.length,
              separatorBuilder: (context, index) => const SizedBox(width: 10),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemBuilder: (context, index) {
                bool isSelected =
                    specialties[index]['name'] == selectedSpecialty ||
                    (selectedSpecialty == null &&
                        specialties[index]['name'] == 'الكل');

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedSpecialty = specialties[index]['name'];
                    });
                  },
                  child: Container(
                    width: 100,
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.blue : Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: isSelected ? Colors.blue : Colors.blue.shade200,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          specialties[index]['icon'],
                          size: 40,
                          color: isSelected ? Colors.white : Colors.blue,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          specialties[index]['name'],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: isSelected ? Colors.white : Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),

          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: doctorsQuery.snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                var doctors = snapshot.data!.docs;

                if (doctors.isEmpty) {
                  return const Center(
                    child: Text("لا يوجد أطباء في هذا التخصص"),
                  );
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(10),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.75,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemCount: doctors.length,
                  itemBuilder: (context, index) {
                    var doctor = doctors[index];
                    String imageUrl = doctor['imageUrl'];
                    String name = doctor['name'] ?? 'طبيب غير معروف';
                    String specialty = doctor['specialty'] ?? 'غير محدد';

                    return Card(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ClipOval(
                            child: Image.network(
                              imageUrl,
                              height: 80,
                              width: 80,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            specialty,
                            style: const TextStyle(color: Colors.grey),
                          ),
                          const SizedBox(height: 8),
                          ElevatedButton(
                            onPressed: () {
                              Get.to(
                                () => DoctorDetailPage(
                                  data: doctor.data() as Map<String, dynamic>,
                                ),
                              );
                            },
                            child: const Text("عرض التفاصيل"),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Container(
            margin: const EdgeInsets.all(10),
            child: FloatingActionButton(
              onPressed: () {
                Get.off(() => AddDoctorPage());
              },
              child: const Icon(Icons.add),
            ),
          ),
        ],
      ),
    );
  }
}

class MyBookingsPage extends StatefulWidget {
  const MyBookingsPage({super.key});

  @override
  State<MyBookingsPage> createState() => _MyBookingsPageState();
}

class _MyBookingsPageState extends State<MyBookingsPage> {
  // دالة لتحويل التاريخ سواء Timestamp أو String
  String formatDate(dynamic date) {
    if (date is Timestamp) {
      DateTime dt = date.toDate().toLocal();
      return "${dt.day}/${dt.month}/${dt.year} - ${dt.hour}:${dt.minute.toString().padLeft(2, '0')}";
    } else if (date is String) {
      return date;
    } else {
      return "غير معروف";
    }
  }

  Future<void> updateBookingStatus(String bookingId, String newStatus) async {
    await FirebaseFirestore.instance
        .collection('bookings')
        .doc(bookingId)
        .update({'status': newStatus});
    Get.snackbar('تم التحديث', 'تم تحديث حالة الحجز إلى $newStatus');
  }

  Future<void> cancelBooking(String bookingId) async {
    await FirebaseFirestore.instance
        .collection('bookings')
        .doc(bookingId)
        .delete();
    Get.snackbar('تم الإلغاء', 'تم إلغاء الحجز بنجاح');
  }

  @override
  Widget build(BuildContext context) {
    String userId = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(title: const Text("حجوزاتي")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('bookings')
            .where('userId', isEqualTo: userId)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("لا يوجد حجوزات حالياً"));
          }

          return ListView(
            padding: const EdgeInsets.all(12),
            children: snapshot.data!.docs.map((doc) {
              var data = doc.data() as Map<String, dynamic>;

              String bookingId = doc.id;
              String doctorName = data['doctorName'] ?? 'طبيب غير معروف';
              String status = data['status'] ?? 'غير معروف';
              String bookingType = data['bookingType'] ?? 'غير محدد';
              String dateStr = formatDate(data['date']);

              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        doctorName,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text('التاريخ: $dateStr'),
                      const SizedBox(height: 4),
                      Text('نوع الحجز: $bookingType'),
                      const SizedBox(height: 4),
                      Text('الحالة: $status'),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              // تغيير الحالة بين pending و confirmed
                              String newStatus = status == 'pending'
                                  ? 'confirmed'
                                  : 'pending';
                              updateBookingStatus(bookingId, newStatus);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              status == 'pending'
                                  ? 'تأكيد الحجز'
                                  : 'إلغاء التأكيد',
                            ),
                          ),
                          const SizedBox(width: 10),
                          ElevatedButton(
                            onPressed: () {
                              Get.defaultDialog(
                                title: 'تأكيد الإلغاء',
                                middleText: 'هل أنت متأكد من إلغاء هذا الحجز؟',
                                textCancel: 'لا',
                                textConfirm: 'نعم',
                                confirmTextColor: Colors.white,
                                onConfirm: () {
                                  cancelBooking(bookingId);
                                  Get.back();
                                },
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text('إلغاء الحجز'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}

class profil extends StatelessWidget {
  const profil({super.key});

  get aa => null;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: ListView(
        padding: EdgeInsets.only(right: 10, left: 10, top: 30, bottom: 20),

        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Row(
                children: [
                  Column(
                    children: [
                      Text(
                        "محمد عبده احمد",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      Text("محمد عبده احمد"),
                    ],
                  ),
                  SizedBox(width: 50),
                  CircleAvatar(
                    maxRadius: 30,
                    backgroundImage: AssetImage("images/profil.jpg"),
                  ),
                ],
              ),

              // child: ListTile(
              //   title: Text("kkkkk"),
              //   subtitle:
              //   trailing:
              //   // Expanded(
              //   //   flex: 8,
              //   //   child: Column(
              //   //     mainAxisAlignment: MainAxisAlignment.start,
              //   //     children: [

              //   //       Text("محمد عبده احمد"),
              //   //     ],
              //   //   ),
              //   // ),

              //   // Expanded(
              //   //   flex: 1,
              //   //  child:

              //   //   ),
              // ),
            ],
          ),
          SizedBox(height: 10),
          Center(
            child: Card(
              child: TextButton(
                onPressed: () {
                  Get.to(Login());
                },
                child: Text(
                  "تعديل الملف الشخصس",
                  style: TextStyle(
                    // backgroundColor: Colors.grey
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
          Divider(),
          ExpansionTile(
            title: Text("fff"),
            leading: Icon(Icons.abc_outlined),
            subtitle: Text("fff"),

            children: [
              Text("fff"),
              Text("fff"),
              Text("fff"),
              Text("fff"),
              Text("fff"),
              Text("fff"),
              Text("fff"),
              Text("fff"),
              Text("fff"),
              Text("fff"),
              Text("fff"),
              Text("fff"),
              Text("fff"),
            ],
          ),

          Column(
            children: [
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: 2,
                itemBuilder: (context, i) {
                  return Card(
                    child: ListBody(
                      children: [
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                        Text("llll"),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
