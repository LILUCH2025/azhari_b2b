import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:convert';

class OmraDetailsScreen extends StatefulWidget {
  const OmraDetailsScreen({super.key});

  @override
  State<OmraDetailsScreen> createState() => _OmraDetailsScreenState();
}

class _OmraDetailsScreenState extends State<OmraDetailsScreen> {

  // لتتبع أي وصف مفتوح
  Map<String, bool> showDescription = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEF6C00), // برتقالي غامق
      appBar: AppBar(
        title: const Text('تفاصيل العمرة'),
        backgroundColor: Colors.deepOrange,
        centerTitle: true,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('omra_details')
            .orderBy('createdAt', descending: true)
            .snapshots(),
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                "لا توجد عمرات حالياً",
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            );
          }

          final docs = snapshot.data!.docs;

          // تقسيم إلى صفوف كل صف يحتوي على زوج عمرات
          List<List<QueryDocumentSnapshot>> rows = [];
          for (var i = 0; i < docs.length; i += 2) {
            rows.add(docs.sublist(i, (i + 2 > docs.length) ? docs.length : i + 2));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: rows.map((row) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: row.map((doc) {
                    final data = doc.data() as Map<String, dynamic>? ?? {};
                    final title = data['title'] ?? "";
                    final imageBase64 = data['image'] as String?;
                    final description = data['description'] ?? "";

                    // نتحقق إذا هذا العنصر مفتوح
                    bool isOpen = showDescription[doc.id] ?? false;

                    return Expanded(
                      child: Container(
                        margin: const EdgeInsets.all(8),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFCC80), // برتقالي فاتح للبطاقة
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 10,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // العنوان
                            Text(
                              title,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.deepOrange,
                              ),
                            ),
                            const SizedBox(height: 12),

                            // الصورة
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: (imageBase64 != null)
                                  ? Image.memory(
                                base64Decode(imageBase64),
                                width: double.infinity,
                                fit: BoxFit.contain,  // ← تظهر الصورة بالكامل
                              )
                                  : Container(
                                height: 140,
                                color: Colors.grey[300],
                                child: const Center(
                                    child: Icon(Icons.broken_image, size: 50)),
                              ),
                            ),
                            const SizedBox(height: 12),

                            // زر عرض الوصف
                            ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  showDescription[doc.id] = !(showDescription[doc.id] ?? false);
                                });
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.deepOrange,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Text(
                                isOpen ? "إخفاء التفاصيل" : "عرض التفاصيل",
                                style: const TextStyle(fontSize: 16),
                              ),
                            ),

                            const SizedBox(height: 12),

                            // الوصف يظهر عند الضغط
                            if (isOpen)
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.9),
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black26,
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Text(
                                  description,
                                  textAlign: TextAlign.justify,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.black87,
                                    height: 1.5,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }
}