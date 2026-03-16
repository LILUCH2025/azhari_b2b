import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminAddTripsScreen extends StatefulWidget {
  const AdminAddTripsScreen({super.key});

  @override
  State<AdminAddTripsScreen> createState() => _AdminAddTripsScreenState();
}

class _AdminAddTripsScreenState extends State<AdminAddTripsScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  Uint8List? _imageBytes;
  bool _isLoading = false;

  // اختيار صورة من المعرض (Web + Mobile)
  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      final bytes = await pickedFile.readAsBytes();
      setState(() {
        _imageBytes = bytes;
      });
    }
  }

  String _convertImageToBase64(Uint8List bytes) => base64Encode(bytes);

  Future<void> _saveTrip() async {
    if (!_formKey.currentState!.validate()) return;
    if (_imageBytes == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء اختيار صورة للرحلة')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      String imageBase64 = _convertImageToBase64(_imageBytes!);

      await FirebaseFirestore.instance.collection('tripsDetails').add({
        'title': _titleController.text.trim(),
        'description': _descriptionController.text.trim(),
        'imageBase64': imageBase64,
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم إضافة الرحلة بنجاح')),
      );

      _titleController.clear();
      _descriptionController.clear();
      setState(() => _imageBytes = null);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('حدث خطأ: $e')),
      );
    }

    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.deepOrange.shade100, // خلفية ناعمة
      appBar: AppBar(
        title: const Text(
          'إضافة رحلة جديدة',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepOrangeAccent,
        centerTitle: true,
        elevation: 4,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: screenWidth > 600 ? 600 : screenWidth * 0.95, // للويب أكبر عرض
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.orange.shade50, // لون البطاقة
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const Text(
                    'أدخل تفاصيل الرحلة',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepOrange,
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _titleController,
                    decoration: const InputDecoration(
                      labelText: 'عنوان الرحلة',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.title, color: Colors.deepOrange),
                    ),
                    validator: (value) =>
                    value == null || value.isEmpty ? 'الرجاء إدخال عنوان' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _descriptionController,
                    decoration: const InputDecoration(
                      labelText: 'وصف الرحلة',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.description, color: Colors.deepOrange),
                    ),
                    maxLines: 5,
                    validator: (value) =>
                    value == null || value.isEmpty ? 'الرجاء إدخال وصف الرحلة' : null,
                  ),
                  const SizedBox(height: 16),
                  _imageBytes == null
                      ? OutlinedButton.icon(
                    onPressed: _pickImage,
                    icon: const Icon(Icons.image, color: Colors.deepOrange),
                    label: const Text('اختر صورة للرحلة',
                        style: TextStyle(color: Colors.deepOrange)),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.deepOrange),
                      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
                    ),
                  )
                      : Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.memory(
                          _imageBytes!,
                          height: 220,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: _pickImage,
                        icon: const Icon(Icons.edit, color: Colors.deepOrange),
                        label: const Text('تغيير الصورة',
                            style: TextStyle(color: Colors.deepOrange)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _isLoading
                      ? const CircularProgressIndicator()
                      : SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _saveTrip,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepOrange,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'حفظ الرحلة',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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