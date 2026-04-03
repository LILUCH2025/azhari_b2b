import 'package:flutter/material.dart';
import '../public/home_screen.dart';
import '../public/omra_screen.dart';
import '../public/visa_screen.dart';
import '../public/trips_screen.dart';
import '../public/ads_screen.dart';
import 'MessagesScreen.dart';
import '../auth/login_screen.dart'; // أو الصفحة الرئيسية

class AgencyHome extends StatelessWidget {
  final String agencyId;

  const AgencyHome({super.key, required this.agencyId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: const Text("وكالة شريكة"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "مرحبا بكم في منصة AZHARI B2B",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),
            const SizedBox(height: 30),
            _btn(context, '✈️ عروض الرحلات'),
            _btn(context, '📄 ملفات الفيزا'),
            _btn(context, '📢 الإعلانات'),
            _btn(context, '💬 الرسائل'),
            _btn(context, '🕋 رحلات العمرة'),
            const SizedBox(height: 20),
            _logoutBtn(context), // زر تسجيل خروج
          ],
        ),
      ),
    );
  }

  Widget _btn(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.orange,
          minimumSize: const Size(double.infinity, 50),
        ),
        onPressed: () {
          if (text == '✈️ عروض الرحلات') {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const TripsScreen()),
            );
          }

          if (text == '📄 ملفات الفيزا') {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const VisaScreen()),
            );
          }

          if (text == '📢 الإعلانات') {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AdsScreen()),
            );
          }

          if (text == '💬 الرسائل') {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => MessagesScreen(agencyId: agencyId)),
            );
          }

          if (text == '🕋 رحلات العمرة') {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const OmraScreen()),
            );
          }
        },
        child: Text(text),
      ),
    );
  }

  Widget _logoutBtn(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.red,
        minimumSize: const Size(double.infinity, 50),
      ),
      onPressed: () {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (_) => HomeScreen(
              onChangeLanguage: () {}, // دالة فارغة
              isLoggedIn: false,
            ),
          ),
              (route) => false,
        );
      },
      child: const Text("تسجيل خروج"),
    );

  }
}