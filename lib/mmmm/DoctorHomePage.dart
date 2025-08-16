import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:doctors_app/mmmm/DoctorBookingsPage.dart';
import 'package:doctors_app/mmmm/DoctorProfilePage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DoctorHomePage extends StatelessWidget {
  const DoctorHomePage({super.key});

  Future<Map<String, dynamic>?> getDoctorData() async {
    var uid = FirebaseAuth.instance.currentUser!.uid;
    var doc = await FirebaseFirestore.instance
        .collection('doctors')
        .doc(uid)
        .get();
    return doc.data();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text("الصفحة الرئيسية للطبيب"),
        backgroundColor: Colors.blueAccent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              Get.offAllNamed('/login');
            },
          ),
        ],
      ),
      body: FutureBuilder<Map<String, dynamic>?>(
        future: getDoctorData(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          var doctorData = snapshot.data!;
          return SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.symmetric(vertical: 10),
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  color: Colors.blueAccent,
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundImage: doctorData['imageUrl'] != null
                            ? NetworkImage(doctorData['imageUrl'])
                            : const AssetImage('assets/default_doctor.png')
                                  as ImageProvider,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "د. ${doctorData['name'] ?? ''}",
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        doctorData['specialty'] ?? '',
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  childAspectRatio: 1,
                  padding: const EdgeInsets.all(10),
                  children: [
                    buildHomeCard(
                      color: Colors.orange,
                      icon: Icons.calendar_today,
                      title: "حجوزاتي",
                      onTap: () => Get.to(DoctorBookingsPage()),
                    ),
                    buildHomeCard(
                      color: Colors.green,
                      icon: Icons.people,
                      title: "مرضاي",
                      onTap: () => Get.toNamed('/patients'),
                    ),
                    buildHomeCard(
                      color: Colors.blue,
                      icon: Icons.person,
                      title: "ملفي الشخصي",
                      onTap: () => Get.to(DoctorProfilePage()),
                    ),
                    buildHomeCard(
                      color: Colors.red,
                      icon: Icons.settings,
                      title: "الإعدادات",
                      onTap: () => Get.toNamed('/settings'),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget buildHomeCard({
    required Color color,
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 4,
        color: Colors.white,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.2),
              radius: 30,
              child: Icon(icon, size: 30, color: color),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
