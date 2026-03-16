import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MoreAdsScreen extends StatelessWidget {
  const MoreAdsScreen({super.key});

  // 🔹 تحقق هل المستخدم وكالة
  Future<bool> isAgencyUser() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return false;

    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .get();

    return doc.exists && doc.data()?['role'] == 'agency';
  }

  // 🔹 جلب الإعلانات من Firestore
  Stream<QuerySnapshot> getAdsStream() {
    return FirebaseFirestore.instance
        .collection('ads')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  // 🔹 بناء بطاقة الإعلان
  Widget buildAdCard(
      String title,
      String description,
      Uint8List? imageBytes,
      bool imageRight,
      ) {
    // الصورة عريضة ومستطيلة
    Widget imageWidget = ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Container(
        height: 280, // ارتفاع البطاقة
        width: double.infinity,
        color: Colors.grey.shade200,
        child: imageBytes != null
            ? Image.memory(
          imageBytes,
          fit: BoxFit.fitWidth, // 🔥 الصورة عريضة بالكامل
          width: double.infinity,
          alignment: Alignment.center,
        )
            : const Center(
          child: Icon(Icons.image_not_supported, size: 40),
        ),
      ),
    );

    Widget textWidget = Padding(
      padding: const EdgeInsets.all(25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.deepOrange,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            description,
            style: const TextStyle(fontSize: 17, height: 1.7),
          ),
        ],
      ),
    );

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: imageRight
            ? [
          Expanded(flex: 4, child: textWidget),
          const SizedBox(width: 15),
          Expanded(flex: 6, child: imageWidget),
        ]
            : [
          Expanded(flex: 6, child: imageWidget),
          const SizedBox(width: 15),
          Expanded(flex: 4, child: textWidget),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("المزيد من الإعلانات"),
        backgroundColor: Colors.deepOrange,
        centerTitle: true,
      ),
      body: FutureBuilder<bool>(
        future: isAgencyUser(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data == false) {
            return const Center(
              child: Text(
                "هذه الصفحة مخصصة فقط للوكالات",
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          return StreamBuilder<QuerySnapshot>(
            stream: getAdsStream(),
            builder: (context, adsSnapshot) {
              if (adsSnapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (!adsSnapshot.hasData || adsSnapshot.data!.docs.isEmpty) {
                return const Center(
                  child: Text(
                    "لا توجد إعلانات حالياً",
                    style: TextStyle(fontSize: 18),
                  ),
                );
              }

              final ads = adsSnapshot.data!.docs;

              return ListView.builder(
                padding: const EdgeInsets.only(bottom: 40, top: 20),
                itemCount: ads.length,
                itemBuilder: (context, index) {
                  final ad = ads[index];

                  final title = ad['title'] ?? '';
                  final description = ad['description'] ?? '';
                  final String imageBase64 = ad['imageBase64'] ?? '';

                  Uint8List? imageBytes;
                  if (imageBase64.isNotEmpty) {
                    try {
                      imageBytes = base64Decode(imageBase64);
                    } catch (e) {
                      imageBytes = null;
                    }
                  }

                  bool imageRight = index % 2 == 0;

                  return buildAdCard(
                    title,
                    description,
                    imageBytes,
                    imageRight,
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}