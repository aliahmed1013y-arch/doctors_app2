import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AddDoctorPage extends StatefulWidget {
  const AddDoctorPage({super.key});

  @override
  State<AddDoctorPage> createState() => _AddDoctorPageState();
}

class _AddDoctorPageState extends State<AddDoctorPage> {
  final nameController = TextEditingController();
  final specialtyController = TextEditingController();
  final imageUrlController = TextEditingController();

  void addDoctor() async {
    await FirebaseFirestore.instance.collection('doctors').add({
      'name': nameController.text,
      'specialty': specialtyController.text,
      'imageUrl': imageUrlController.text,
    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("إضافة طبيب")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "الاسم"),
            ),
            TextField(
              controller: specialtyController,
              decoration: const InputDecoration(labelText: "التخصص"),
            ),
            TextField(
              controller: imageUrlController,
              decoration: const InputDecoration(labelText: "رابط الصورة"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: addDoctor, child: const Text("إضافة")),
          ],
        ),
      ),
    );
  }
}
