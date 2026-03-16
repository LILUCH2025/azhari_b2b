import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TripDetailsScreen extends StatelessWidget {
  const TripDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل الرحلات'),
        backgroundColor: Colors.deepOrangeAccent,
        centerTitle: true,
      ),
      body: Container(
        color: Colors.deepOrange.shade800, // خلفية الصفحة برتقالي غامق
        child: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance.collection('tripsDetails').snapshots(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final trips = snapshot.data!.docs;

            if (trips.isEmpty) {
              return const Center(
                child: Text(
                  'لا توجد رحلات حالياً',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              );
            }

            // نجمع الرحلات في صفوف كل صف زوج رحلات
            List<Widget> rows = [];
            for (int i = 0; i < trips.length; i += 2) {
              final firstTrip = trips[i];
              final secondTrip = (i + 1 < trips.length) ? trips[i + 1] : null;

              rows.add(
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: TripCard(trip: firstTrip, screenWidth: screenWidth)),
                    const SizedBox(width: 12),
                    if (secondTrip != null)
                      Expanded(child: TripCard(trip: secondTrip, screenWidth: screenWidth)),
                    if (secondTrip == null) Expanded(child: Container()), // إذا فردية
                  ],
                ),
              );

              rows.add(const SizedBox(height: 16));
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: rows,
              ),
            );
          },
        ),
      ),
    );
  }
}

// بطاقة الرحلة
class TripCard extends StatelessWidget {
  final QueryDocumentSnapshot trip;
  final double screenWidth;

  const TripCard({super.key, required this.trip, required this.screenWidth});

  @override
  Widget build(BuildContext context) {
    final String base64Str = trip['imageBase64'] ?? '';
    Uint8List? imageBytes;
    try {
      if (base64Str.isNotEmpty) {
        imageBytes = base64Decode(base64Str);
      }
    } catch (e) {
      imageBytes = null;
    }

    return Card(
      color: Colors.orange.shade100,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 6,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // العنوان
            Text(
              trip['title'] ?? '',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.deepOrange,
              ),
            ),
            const SizedBox(height: 8),

            // الصورة
            if (imageBytes != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.memory(
                  imageBytes,
                  width: double.infinity,
                  height: screenWidth * 0.4, // نسبة الشاشة لارتفاع الصورة
                  fit: BoxFit.cover,
                ),
              ),
            const SizedBox(height: 8),

            // زر عرض الوصف
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text(trip['title'] ?? ''),
                      content: Text(trip['description'] ?? ''),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('إغلاق'),
                        ),
                      ],
                    ),
                  );
                },
                child: const Text('عرض الوصف'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}