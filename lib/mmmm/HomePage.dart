import 'package:doctors_app/mmmm/DoctorDetailPage.dart';
import 'package:doctors_app/mmmm/MyBookingsPage%20.dart';
import 'package:doctors_app/mmmm/controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final DoctorController controller = Get.put(DoctorController());

  int _selectedIndex = 0;

  // الصفحات
  List<Widget> _pages = [];

  @override
  void initState() {
    super.initState();
    _pages = [
      buildDoctorsPage(), // صفحة الأطباء
      MyBookingsPage(), // صفحة الحجوزات
    ];
  }

  // دالة بناء صفحة الأطباء
  Widget buildDoctorsPage() {
    return Column(
      children: [
        // حقل البحث
        Padding(
          padding: EdgeInsets.all(8.0),
          child: TextField(
            onChanged: (value) => controller.filterDoctors(value),
            decoration: InputDecoration(
              hintText: 'ابحث عن طبيب...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),

        // GridView للأطباء
        Expanded(
          child: Obx(() {
            if (controller.filteredDoctors.isEmpty) {
              return Center(child: Text('لا يوجد أطباء مطابقين'));
            }
            return GridView.builder(
              padding: EdgeInsets.all(8),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // عدد الأعمدة
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.75,
              ),
              itemCount: controller.filteredDoctors.length,
              itemBuilder: (context, index) {
                var doctor = controller.filteredDoctors[index];
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.network(
                        doctor['imageUrl'],
                        height: 80,
                        width: 80,
                        fit: BoxFit.cover,
                      ),
                      SizedBox(height: 10),
                      Text(
                        doctor['name'],
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(doctor['specialty']),
                      SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: () {
                          Get.to(() => DoctorDetailPage(data: doctor));
                        },
                        child: Text('عرض التفاصيل'),
                      ),
                    ],
                  ),
                );
              },
            );
          }),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('الأطباء')),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.local_hospital),
            label: 'الأطباء',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'الحجوزات',
          ),
        ],
      ),
    );
  }
}
