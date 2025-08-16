import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyBookingsPage extends StatelessWidget {
  const MyBookingsPage({super.key});

  String formatDate(Timestamp timestamp) {
    DateTime date = timestamp.toDate().toLocal();
    return "${date.year}-${date.month}-${date.day} ${date.hour}:${date.minute}";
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
      appBar: AppBar(
        title: const Text("حجوزاتي"),
        backgroundColor: Colors.teal,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('bookings')
            .where('userId', isEqualTo: userId)
            .orderBy('date', descending: false)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                "لا يوجد حجوزات حالياً",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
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
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 4,
                margin: const EdgeInsets.symmetric(vertical: 8),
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
                          color: Colors.teal,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text('📅 التاريخ: $dateStr'),
                      Text('📌 نوع الحجز: $bookingType'),
                      Text('⚡ الحالة: $status'),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              String newStatus = status == 'pending'
                                  ? 'confirmed'
                                  : 'pending';
                              updateBookingStatus(bookingId, newStatus);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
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
