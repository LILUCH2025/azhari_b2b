import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart'; // kIsWeb
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';

class AdminAddAdsScreen extends StatefulWidget {
  const AdminAddAdsScreen({super.key});

  @override
  State<AdminAddAdsScreen> createState() => _AdminAddAdsScreenState();
}

class _AdminAddAdsScreenState extends State<AdminAddAdsScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  Uint8List? _pickedImageBytes;
  bool _isLoading = false;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? image =
    await _picker.pickImage(source: ImageSource.gallery, imageQuality: 80);

    if (image != null) {
      final bytes = await image.readAsBytes();
      setState(() {
        _pickedImageBytes = bytes;
      });
    }
  }

  Future<void> _addAd() async {
    if (!_formKey.currentState!.validate() || _pickedImageBytes == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء ملء كل الحقول واختيار صورة')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final base64Image = base64Encode(_pickedImageBytes!);

      await FirebaseFirestore.instance.collection('ads').add({
        'title': _titleController.text.trim(),
        'description': _descriptionController.text.trim(),
        'imageBase64': base64Image,
        'createdAt': Timestamp.now(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم إضافة الإعلان بنجاح!')),
      );

      _titleController.clear();
      _descriptionController.clear();
      setState(() {
        _pickedImageBytes = null;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('حدث خطأ: $e')),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Widget _buildImagePreview() {
    if (_pickedImageBytes != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.memory(
          _pickedImageBytes!,
          height: 220,
          width: double.infinity,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              height: 220,
              color: Colors.grey.shade300,
              child: const Center(child: Text('فشل تحميل الصورة')),
            );
          },
        ),
      );
    } else {
      return Container(
        height: 220,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.orange.shade100,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.deepOrange, width: 2),
        ),
        child: const Center(
            child: Text(
              'اضغط هنا لاختيار صورة',
              style: TextStyle(color: Colors.deepOrange),
            )),
      );
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade50, // 🔹 خلفية برتقالية فاتحة
      appBar: AppBar(
        title: const Text('إضافة إعلان جديد'),
        backgroundColor: Colors.deepOrange,
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white, // البطاقة بيضاء
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // ===== العنوان =====
                  TextFormField(
                    controller: _titleController,
                    decoration: InputDecoration(
                      labelText: 'عنوان الإعلان',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: const BorderSide(color: Colors.deepOrange),
                      ),
                    ),
                    validator: (value) => value == null || value.isEmpty
                        ? 'الرجاء إدخال عنوان الإعلان'
                        : null,
                  ),
                  const SizedBox(height: 20),

                  // ===== الوصف =====
                  TextFormField(
                    controller: _descriptionController,
                    maxLines: 4,
                    decoration: InputDecoration(
                      labelText: 'وصف الإعلان',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: const BorderSide(color: Colors.deepOrange),
                      ),
                    ),
                    validator: (value) => value == null || value.isEmpty
                        ? 'الرجاء إدخال وصف الإعلان'
                        : null,
                  ),
                  const SizedBox(height: 25),

                  // ===== اختيار الصورة =====
                  GestureDetector(
                    onTap: _pickImage,
                    child: _buildImagePreview(),
                  ),
                  const SizedBox(height: 30),

                  // ===== زر الإضافة =====
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _addAd,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepOrange,
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                      ),
                      child: _isLoading
                          ? const CircularProgressIndicator(
                          color: Colors.white)
                          : const Text(
                        'إضافة الإعلان',
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}