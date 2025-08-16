import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';

class DoctorDetailPage extends StatefulWidget {
  final Map<String, dynamic> data;

  const DoctorDetailPage({super.key, required this.data});

  @override
  State<DoctorDetailPage> createState() => _DoctorDetailPageState();
}

class _DoctorDetailPageState extends State<DoctorDetailPage> {
  String bookingType = 'حضوري';
  final List<String> bookingTypes = ['حضوري', 'جلسة فيديو', 'دردشة'];

  DateTime? selectedDate;
  String? selectedTime;

  final int startHour = 9;
  final int endHour = 17;

  late Future<void> _localeInit;

  @override
  void initState() {
    super.initState();
    _localeInit = initializeDateFormatting('ar', null);
  }

  List<DateTime> generateDaysFromTodayToEndOfYear() {
    DateTime now = DateTime.now();
    DateTime endOfYear = DateTime(now.year, 12, 31);
    int totalDays = endOfYear.difference(now).inDays + 1;
    return List.generate(totalDays, (index) => now.add(Duration(days: index)));
  }

  List<String> generateTimes() {
    List<String> times = [];
    for (int hour = startHour; hour < endHour; hour++) {
      times.add("${hour.toString().padLeft(2, '0')}:00");
      times.add("${hour.toString().padLeft(2, '0')}:30");
    }
    return times;
  }

  Future<void> bookAppointment() async {
    if (selectedDate == null) {
      Get.snackbar("خطأ", "يرجى اختيار اليوم أولاً");
      return;
    }
    if (selectedTime == null) {
      Get.snackbar("خطأ", "يرجى اختيار الوقت أولاً");
      return;
    }

    try {
      List<String> parts = selectedTime!.split(':');
      int hour = int.parse(parts[0]);
      int minute = int.parse(parts[1]);

      DateTime bookingDateTime = DateTime(
        selectedDate!.year,
        selectedDate!.month,
        selectedDate!.day,
        hour,
        minute,
      );

      final existing = await FirebaseFirestore.instance
          .collection('bookings')
          .where('doctorId', isEqualTo: widget.data['uid'])
          .where('dateTime', isEqualTo: Timestamp.fromDate(bookingDateTime))
          .get();

      if (existing.docs.isNotEmpty) {
        Get.snackbar('الموعد غير متاح', 'تم حجز هذا الموعد بالفعل');
        return;
      }

      await FirebaseFirestore.instance.collection('bookings').add({
        'doctorId': widget.data['uid'],
        'doctorName': widget.data['name'],
        'userId': FirebaseAuth.instance.currentUser!.uid,
        'userName': FirebaseAuth.instance.currentUser!.displayName ?? '',
        'dateTime': Timestamp.fromDate(bookingDateTime),
        'status': 'pending',
        'bookingType': bookingType,
        'createdAt': FieldValue.serverTimestamp(),
      });

      Get.snackbar('تم الحجز', 'تم إرسال الحجز بنجاح');
    } catch (e) {
      Get.snackbar('خطأ', 'حدث خطأ أثناء الحجز');
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _localeInit,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return Scaffold(
            appBar: AppBar(title: Text(widget.data['name'] ?? 'تفاصيل الطبيب')),
            body: Center(child: CircularProgressIndicator()),
          );
        }

        List<DateTime> days = generateDaysFromTodayToEndOfYear();
        List<String> times = generateTimes();

        return Scaffold(
          appBar: AppBar(title: Text(widget.data['name'] ?? 'تفاصيل الطبيب')),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                if (widget.data['imageUrl'] != null &&
                    widget.data['imageUrl'].isNotEmpty)
                  Center(
                    child: CircleAvatar(
                      radius: 60,
                      backgroundImage: NetworkImage(widget.data['imageUrl']),
                    ),
                  ),
                SizedBox(height: 16),
                Center(
                  child: Column(
                    children: [
                      Text(
                        widget.data['name'] ?? '',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        widget.data['speciality'] ?? '',
                        style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  'تفاصيل عن الطبيب:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  widget.data['description'] ?? '',
                  style: TextStyle(fontSize: 16),
                ),
                SizedBox(height: 20),

                Text("نوع الحجز:"),
                DropdownButton<String>(
                  value: bookingType,
                  items: bookingTypes.map((String type) {
                    return DropdownMenuItem<String>(
                      value: type,
                      child: Text(type),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      bookingType = newValue!;
                    });
                  },
                ),
                SizedBox(height: 20),

                Text("اختر اليوم:"),
                SizedBox(
                  height: 90,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: days.length,
                    separatorBuilder: (_, __) => SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      DateTime day = days[index];
                      String dayName = DateFormat('EEEE', 'ar').format(day);
                      bool isSelected = selectedDate == day;

                      return AnimatedContainer(
                        duration: Duration(milliseconds: 250),
                        curve: Curves.easeInOut,
                        width: 90,
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.blue : Colors.grey[200],
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: Colors.blue.withOpacity(0.5),
                                    blurRadius: 8,
                                    offset: Offset(0, 4),
                                  ),
                                ]
                              : [],
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: () {
                              setState(() {
                                selectedDate = day;
                                selectedTime = null; // إعادة تعيين الوقت
                              });
                            },
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    dayName,
                                    style: TextStyle(
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.black,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    "${day.day}/${day.month}",
                                    style: TextStyle(
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 20),

                if (selectedDate != null) ...[
                  Text("اختر الوقت:"),
                  SizedBox(
                    height: 60,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: times.length,
                      separatorBuilder: (_, __) => SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        bool isSelected = selectedTime == times[index];
                        return AnimatedContainer(
                          duration: Duration(milliseconds: 200),
                          curve: Curves.easeInOut,
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected ? Colors.blue : Colors.grey[200],
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: isSelected
                                ? [
                                    BoxShadow(
                                      color: Colors.blue.withOpacity(0.4),
                                      blurRadius: 6,
                                      offset: Offset(0, 3),
                                    ),
                                  ]
                                : [],
                          ),
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedTime = times[index];
                              });
                            },
                            child: Center(
                              child: Text(
                                times[index],
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],

                SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: bookAppointment,
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text("احجز الآن", style: TextStyle(fontSize: 18)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// // صفحة المحادثة

// class DoctorDetailPage extends StatefulWidget {
//   final Map<String, dynamic> data;

//   const DoctorDetailPage({super.key, required this.data});

//   @override
//   State<DoctorDetailPage> createState() => _DoctorDetailPageState();
// }

// class _DoctorDetailPageState extends State<DoctorDetailPage> {
//   String bookingType = 'حضوري';
//   final List<String> bookingTypes = ['حضوري', 'جلسة فيديو', 'دردشة'];

//   Future<void> bookAppointment(BuildContext context) async {
//     DateTime? pickedDate = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime.now(),
//       lastDate: DateTime(2100),
//     );

//     if (pickedDate != null) {
//       TimeOfDay? pickedTime = await showTimePicker(
//         context: context,
//         initialTime: TimeOfDay.now(),
//       );

//       if (pickedTime != null) {
//         DateTime finalDateTime = DateTime(
//           pickedDate.year,
//           pickedDate.month,
//           pickedDate.day,
//           pickedTime.hour,
//           pickedTime.minute,
//         );

//         await FirebaseFirestore.instance.collection('bookings').add({
//           'doctorId': widget.data['uid'],
//           'doctorName': widget.data['name'],
//           'userId': FirebaseAuth.instance.currentUser!.uid,
//           'userName': FirebaseAuth.instance.currentUser!.displayName ?? '',
//           'date': finalDateTime,
//           'status': 'pending',
//           'bookingType': bookingType,
//           'createdAt': FieldValue.serverTimestamp(),
//         });

//         Get.snackbar('تم الحجز', 'تم إرسال الحجز بنجاح');
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text(widget.data['name'] ?? 'تفاصيل الطبيب')),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               widget.data['speciality'] ?? '',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: 10),
//             Text(widget.data['description'] ?? ''),
//             SizedBox(height: 20),
//             Text("نوع الحجز:"),
//             DropdownButton<String>(
//               value: bookingType,
//               items: bookingTypes.map((String type) {
//                 return DropdownMenuItem<String>(value: type, child: Text(type));
//               }).toList(),
//               onChanged: (String? newValue) {
//                 setState(() {
//                   bookingType = newValue!;
//                 });
//               },
//             ),
//             SizedBox(height: 20),

//             Spacer(),
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: () => bookAppointment(context),
//                 child: Text("احجز الآن"),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class DoctorDetailPage extends StatefulWidget {
//   final Map<String, dynamic> data;

//   const DoctorDetailPage({super.key, required this.data});

//   @override
//   State<DoctorDetailPage> createState() => _DoctorDetailPageState();
// }

// class _DoctorDetailPageState extends State<DoctorDetailPage> {
//   String bookingType = 'حضوري';
//   final List<String> bookingTypes = ['حضوري', 'جلسة فيديو', 'دردشة'];

//   Future<void> bookAppointment(BuildContext context) async {
//     DateTime? pickedDate = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime.now(),
//       lastDate: DateTime(2100),
//     );

//     if (pickedDate != null) {
//       TimeOfDay? pickedTime = await showTimePicker(
//         context: context,
//         initialTime: TimeOfDay.now(),
//       );

//       if (pickedTime != null) {
//         DateTime finalDateTime = DateTime(
//           pickedDate.year,
//           pickedDate.month,
//           pickedDate.day,
//           pickedTime.hour,
//           pickedTime.minute,
//         );

//         await FirebaseFirestore.instance.collection('bookings').add({
//           'doctorId': widget.data['uid'],
//           'doctorName': widget.data['name'],
//           'userId': FirebaseAuth.instance.currentUser!.uid,
//           'userName': FirebaseAuth.instance.currentUser!.displayName ?? '',
//           'date': finalDateTime,
//           'status': 'pending',
//           'bookingType': bookingType, // حفظ نوع الحجز
//           'createdAt': FieldValue.serverTimestamp(),
//         });

//         Get.snackbar('تم الحجز', 'تم إرسال الحجز بنجاح');
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text(widget.data['name'] ?? 'تفاصيل الطبيب')),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               widget.data['speciality'] ?? '',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: 10),
//             Text(widget.data['description'] ?? ''),
//             SizedBox(height: 20),
//             Text("نوع الحجز:"),
//             DropdownButton<String>(
//               value: bookingType,
//               items: bookingTypes.map((String type) {
//                 return DropdownMenuItem<String>(value: type, child: Text(type));
//               }).toList(),
//               onChanged: (String? newValue) {
//                 setState(() {
//                   bookingType = newValue!;
//                 });
//               },
//             ),
//             Spacer(),
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: () => bookAppointment(context),
//                 child: Text("احجز الآن"),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
