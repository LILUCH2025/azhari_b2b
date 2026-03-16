import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../agency/MoreAdsScreen.dart';

class AdsScreen extends StatelessWidget {
  const AdsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        centerTitle: true,
        title: const Text(
          'إعلانات وكالة أزهري',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [

            // ===== بانر أطول =====
            SizedBox(
              width: double.infinity,
              height: 420,
              child: Image.asset(
                'assets/images/ads_banner.jpeg',
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            // ===== كادر التخفيضات =====
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.deepOrange,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.deepOrange.withOpacity(0.4),
                    blurRadius: 15,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: const Column(
                children: [
                  Text(
                    'تخفيضات عطلتي في أوت وجويلية',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'مرحبا بكم في وكالة أزهري للسياحة و السفر',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // ===== الصف الأول: العناوين + نصوص + صور =====
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // ===== رحلات إلى تونس =====
                  Expanded(
                    child: Column(
                      children: [
                        const Text(
                          'رحلات إلى تونس',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.deepOrange,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'استمتع بأجمل الشواطئ والمناظر الطبيعية الخلابة في برامج سياحية مميزة.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 14),
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.asset(
                            'assets/images/tunisia.jpg',
                            height: 180,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 10),

                  // ===== تذاكر الخطوط الجوية الجزائرية =====
                  Expanded(
                    child: Column(
                      children: [
                        const Text(
                          'تذاكر الخطوط الجوية الجزائرية',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.deepOrange,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'احصل على عروض وخصومات حصرية على الرحلات الداخلية والدولية.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 14),
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.asset(
                            'assets/images/airline.jpg',
                            height: 180,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 10),

                  // ===== عطلتي الصيفية =====
                  Expanded(
                    child: Column(
                      children: [
                        const Text(
                          'عطلتي الصيفية',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.deepOrange,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'باقات سفر كاملة تشمل الإقامة والنقل والأنشطة الترفيهية لعطلة لا تُنسى.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 14),
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.asset(
                            'assets/images/summer_vacation.jpg',
                            height: 180,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                  ),

                ],
              ),
            ),

            const SizedBox(height: 20),

            // ===== زر المزيد =====
            ElevatedButton(
              onPressed: () async {
                final user = FirebaseAuth.instance.currentUser;

                if (user != null) {
                  // المستخدم مسجل، نفتح صفحة MoreAdsScreen
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MoreAdsScreen(),
                    ),
                  );
                } else {
                  // المستخدم مش مسجل، نعرض رسالة
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('هذه الصفحة مخصصة فقط للمستخدمين المسجلين'),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                'المزيد',
                style: TextStyle(fontSize: 18),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}