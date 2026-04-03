import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminCustomerMessagesScreen extends StatelessWidget {
  const AdminCustomerMessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      appBar: AppBar(
        title: const Text(
          'رسائل الزبائن',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
        elevation: 6,
        shadowColor: Colors.deepOrangeAccent.withOpacity(0.5),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('customer_messages')
            .orderBy('timestamp', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(
                color: Colors.deepOrange,
              ),
            );
          }

          final messages = snapshot.data!.docs;

          if (messages.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.mark_email_unread,
                      size: 80, color: Colors.orange.shade300),
                  const SizedBox(height: 20),
                  Text(
                    'لا توجد رسائل حالياً',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey.shade700,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 20),
            itemCount: messages.length,
            itemBuilder: (context, index) {
              final msg = messages[index];

              return Center(
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.9, // عرض البطاقة 90% من الشاشة
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 8,
                    shadowColor: Colors.orangeAccent.withOpacity(0.3),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.orange.shade100, Colors.orange.shade300],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _messageField("الاسم", msg['name'], true),
                          const SizedBox(height: 8),
                          _messageField("البريد الإلكتروني", msg['email'], false),
                          const SizedBox(height: 8),
                          _messageField("الرسالة", msg['message'], false),
                          const SizedBox(height: 10),
                          Text(
                            msg['timestamp'] != null
                                ? "تم الإرسال: ${msg['timestamp'].toDate()}"
                                : "تم الإرسال: غير معروف",
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[700],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  // دالة لتنسيق كل حقل داخل البطاقة
  Widget _messageField(String label, String value, bool bold) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: "$label: ",
            style: TextStyle(
              fontWeight: bold ? FontWeight.bold : FontWeight.w600,
              fontSize: 15,
              color: Colors.deepOrange.shade800,
            ),
          ),
          TextSpan(
            text: value,
            style: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 15,
              color: Colors.deepOrange.shade900,
            ),
          ),
        ],
      ),
    );
  }
}