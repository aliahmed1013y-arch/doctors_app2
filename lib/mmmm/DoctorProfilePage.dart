import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DoctorProfilePage extends StatefulWidget {
  const DoctorProfilePage({super.key});

  @override
  State<DoctorProfilePage> createState() => _DoctorProfilePageState();
}

class _DoctorProfilePageState extends State<DoctorProfilePage> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  bool _isLoading = true;

  // بيانات الطبيب
  String name = '';
  String specialty = '';
  String description = '';
  String imageUrl = '';

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    loadDoctorData();
  }

  Future<void> loadDoctorData() async {
    String uid = _auth.currentUser!.uid;
    DocumentSnapshot doc = await _firestore
        .collection('doctors')
        .doc(uid)
        .get();

    if (doc.exists) {
      var data = doc.data() as Map<String, dynamic>;

      setState(() {
        name = data['name'] ?? '';
        specialty = data['specialty'] ?? '';
        description = data['description'] ?? '';
        imageUrl = data['imageUrl'] ?? '';
        _isLoading = false;
      });
    }
  }

  Future<void> updateDoctorData() async {
    if (!_formKey.currentState!.validate()) return;

    _formKey.currentState!.save();

    String uid = _auth.currentUser!.uid;

    await _firestore.collection('doctors').doc(uid).update({
      'name': name,
      'specialty': specialty,
      'description': description,
      'imageUrl': imageUrl,
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('تم تحديث الملف الشخصي')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ملفي الشخصي')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // عرض صورة الطبيب
                      CircleAvatar(
                        radius: 60,
                        backgroundImage: imageUrl.isNotEmpty
                            ? NetworkImage(imageUrl)
                            : const AssetImage('assets/default_doctor.png')
                                  as ImageProvider,
                      ),
                      const SizedBox(height: 20),

                      // حقل الاسم
                      TextFormField(
                        initialValue: name,
                        decoration: const InputDecoration(
                          labelText: 'الاسم',
                          border: OutlineInputBorder(),
                        ),
                        validator: (val) =>
                            val == null || val.isEmpty ? 'الاسم مطلوب' : null,
                        onSaved: (val) => name = val ?? '',
                      ),
                      const SizedBox(height: 15),

                      // حقل التخصص
                      TextFormField(
                        initialValue: specialty,
                        decoration: const InputDecoration(
                          labelText: 'التخصص',
                          border: OutlineInputBorder(),
                        ),
                        validator: (val) =>
                            val == null || val.isEmpty ? 'التخصص مطلوب' : null,
                        onSaved: (val) => specialty = val ?? '',
                      ),
                      const SizedBox(height: 15),

                      // حقل الوصف
                      TextFormField(
                        initialValue: description,
                        decoration: const InputDecoration(
                          labelText: 'الوصف',
                          border: OutlineInputBorder(),
                        ),
                        maxLines: 4,
                        onSaved: (val) => description = val ?? '',
                      ),
                      const SizedBox(height: 15),

                      // رابط صورة (اختياري)
                      TextFormField(
                        initialValue: imageUrl,
                        decoration: const InputDecoration(
                          labelText: 'رابط الصورة (اختياري)',
                          border: OutlineInputBorder(),
                        ),
                        onSaved: (val) => imageUrl = val ?? '',
                      ),
                      const SizedBox(height: 30),

                      ElevatedButton(
                        onPressed: updateDoctorData,
                        child: const Text('تحديث الملف الشخصي'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}
