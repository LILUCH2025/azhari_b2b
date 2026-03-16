import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:typed_data';
import 'dart:convert';

class AdminAddOmraScreen extends StatefulWidget {
  const AdminAddOmraScreen({super.key});

  @override
  State<AdminAddOmraScreen> createState() => _AdminAddOmraScreenState();
}

class _AdminAddOmraScreenState extends State<AdminAddOmraScreen> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();

  String? _base64Image; // صورة Base64
  Uint8List? _imageBytes; // للمعاينة
  final ImagePicker _picker = ImagePicker();

  // ===== اختيار صورة =====
  Future pickImage() async {
    final XFile? pickedFile =
    await _picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      final bytes = await pickedFile.readAsBytes();
      String base64String = base64Encode(bytes);

      setState(() {
        _base64Image = base64String;
        _imageBytes = bytes;
      });
    }
  }

  // ===== حفظ البيانات =====
  Future saveData() async {
    if (_titleController.text.isEmpty ||
        _descController.text.isEmpty ||
        _base64Image == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('يرجى ملء العنوان والوصف واختيار صورة'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      await FirebaseFirestore.instance.collection('omra_details').add({
        'title': _titleController.text,
        'description': _descController.text,
        'image': _base64Image,
        'createdAt': FieldValue.serverTimestamp(),
      });

      _titleController.clear();
      _descController.clear();

      setState(() {
        _base64Image = null;
        _imageBytes = null;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('تم حفظ البيانات بنجاح'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('خطأ: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ===== خلفية برتقالية جذابة =====
      backgroundColor: const Color(0xFFFFA726), // برتقالي مشرق
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.95),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                  spreadRadius: 2,
                ),
              ],
            ),
            width: MediaQuery.of(context).size.width > 600
                ? 600
                : double.infinity, // مركزي على الهواتف والويب
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  "إضافة عمرة جديدة",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepOrange,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),

                // العنوان
                TextField(
                  controller: _titleController,
                  decoration: InputDecoration(
                    labelText: 'العنوان',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.title, color: Colors.deepOrange),
                  ),
                ),
                const SizedBox(height: 20),

                // الوصف
                TextField(
                  controller: _descController,
                  maxLines: 5,
                  decoration: InputDecoration(
                    labelText: 'الوصف',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.description, color: Colors.deepOrange),
                  ),
                ),
                const SizedBox(height: 20),

                // اختيار صورة
                GestureDetector(
                  onTap: pickImage,
                  child: Container(
                    height: 180,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.deepOrange, width: 2),
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.orange[50],
                    ),
                    child: _imageBytes == null
                        ? const Center(
                      child: Text(
                        "اضغط لاختيار صورة",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.deepOrange,
                        ),
                      ),
                    )
                        : ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.memory(
                        _imageBytes!,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // زر الحفظ
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: saveData,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 5,
                    ),
                    child: const Text(
                      "حفظ",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}