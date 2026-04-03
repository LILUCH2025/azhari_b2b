import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  // روابط وسائل التواصل
  final String facebookUrl =
      'https://www.facebook.com/share/14Sez1MSK8y/?mibextid=wwXIfr';
  final String instagramUrl =
      'https://www.instagram.com/_azhari_ouleddjellal_?igsh=MXFvbnVlbHlpenF3Nw==';
  final String mapsUrl =
      'https://maps.app.goo.gl/XAivjnYRwHcmdssK7';

  // Controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  // فتح الروابط
  void _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isAr = Localizations.localeOf(context).languageCode == 'ar';
    final bool isWide = MediaQuery.of(context).size.width > 800;

    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 30),
              Text(
                isAr ? 'اتصل بنا' : 'Contact Us',
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepOrange,
                ),
              ),
              const SizedBox(height: 20),
              Image.asset(
                'assets/images/logo.png',
                height: 180,
              ),
              const SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: isWide
                    ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _contactCard(isAr)),
                    const SizedBox(width: 20),
                    Expanded(child: _formCard(isAr)),
                  ],
                )
                    : Column(
                  children: [
                    _contactCard(isAr),
                    const SizedBox(height: 20),
                    _formCard(isAr),
                  ],
                ),
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  // بطاقة معلومات الاتصال
  Widget _contactCard(bool isAr) {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: _cardStyle(),
      child: Column(
        children: [
          const Text(
            '📞 2135605579577',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text(
            '📧 azhari.ouleddjellal@gmail.com',
            style: TextStyle(fontSize: 18),
          ),
          const SizedBox(height: 20),
          Text(
            isAr
                ? 'يمكنك التواصل معنا لأي استفسار أو حجز رحلات.'
                : 'You can contact us for any inquiries.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _socialButton(Icons.facebook, Colors.blue, facebookUrl),
              const SizedBox(width: 20),
              _socialButton(Icons.camera_alt, Colors.pink, instagramUrl),
              const SizedBox(width: 20),
              _socialButton(Icons.location_on, Colors.red, mapsUrl),
            ],
          ),
        ],
      ),
    );
  }

  // بطاقة نموذج الإرسال + Firestore
  Widget _formCard(bool isAr) {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: _cardStyle(),
      child: Column(
        children: [
          TextField(
            controller: nameController,
            decoration: InputDecoration(
              labelText: isAr ? 'الاسم' : 'Name',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 15),
          TextField(
            controller: emailController,
            decoration: InputDecoration(
              labelText: isAr ? 'البريد الإلكتروني' : 'Email',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 15),
          TextField(
            controller: messageController,
            maxLines: 4,
            decoration: InputDecoration(
              labelText: isAr ? 'اكتب رسالتك' : 'Message',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: _sendMessage,
              child: Text(
                isAr ? 'إرسال' : 'Send',
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // وظيفة إرسال الرسالة
  void _sendMessage() async {
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        messageController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('يرجى ملء جميع الحقول'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      await FirebaseFirestore.instance.collection('customer_messages').add({
        'name': nameController.text.trim(),
        'email': emailController.text.trim(),
        'message': messageController.text.trim(),
        'timestamp': FieldValue.serverTimestamp(),
        'status': 'pending', // حالة غير مضافة للرد
      });

      nameController.clear();
      emailController.clear();
      messageController.clear();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('تم إرسال رسالتك بنجاح'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('حدث خطأ: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // تصميم موحد للبطاقات
  BoxDecoration _cardStyle() {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      gradient: LinearGradient(
        colors: [Colors.orange.shade100, Colors.orange.shade300],
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.orange.withOpacity(0.2),
          blurRadius: 15,
          offset: const Offset(0, 8),
        ),
      ],
    );
  }

  // أزرار وسائل التواصل
  Widget _socialButton(IconData icon, Color color, String url) {
    return GestureDetector(
      onTap: () => _launchUrl(url),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white),
      ),
    );
  }
}