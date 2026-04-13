import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // 👈 إضافة جديدة

import '../auth/login_screen.dart';
import 'about_us_screen.dart';
import 'contact_screen.dart';
import 'ads_screen.dart';
import 'omra_screen.dart';
import 'visa_screen.dart';
import 'trips_screen.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onChangeLanguage;

  const HomeScreen({
    super.key,
    required this.onChangeLanguage,
    required bool isLoggedIn,
  });

  // 👇 فتح رابط التحميل
  Future<void> _downloadApp() async {
    final Uri url = Uri.parse(
      'https://github.com/LILUCH2025/azhari_b2b/releases/download/v1.0/app-release.apk',
    );

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isAr =
        Localizations.localeOf(context).languageCode == 'ar';

    final bool isDesktop =
        MediaQuery.of(context).size.width > 900;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: Row(
          children: [
            Image.asset(
              'assets/images/logo.png',
              height: 80,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 10),
            const Text(
              'Azhari Travel',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: isDesktop
            ? [
          _menuItem(context, isAr ? 'الرئيسية' : 'Accueil'),
          _menuItem(context, isAr ? 'من نحن' : 'À propos'),
          _menuItem(context, isAr ? 'الإعلانات' : 'Annonces'),
          _menuItem(context, isAr ? 'الرحلات' : 'Voyages'),
          _menuItem(context, isAr ? 'الفيزا' : 'Visas'),
          _menuItem(context, isAr ? 'العمرة' : 'Omra'),
          _menuItem(context, isAr ? 'اتصل بنا' : 'Contact'),
          IconButton(
            onPressed: onChangeLanguage,
            icon: const Icon(Icons.language, color: Colors.white),
          ),
          const SizedBox(width: 15),
        ]
            : null,
      ),

      drawer: isDesktop
          ? null
          : Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Colors.orange),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Icon(Icons.flight_takeoff,
                      size: 40, color: Colors.white),
                  SizedBox(height: 10),
                  Text(
                    'Azhari Travel',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ],
              ),
            ),
            _drawerItem(context, isAr ? 'الرئيسية' : 'Accueil'),
            _drawerItem(context, isAr ? 'من نحن' : 'À propos'),
            _drawerItem(context, isAr ? 'الإعلانات' : 'Annonces'),
            _drawerItem(context, isAr ? 'الرحلات' : 'Voyages'),
            _drawerItem(context, isAr ? 'الفيزا' : 'Visas'),
            _drawerItem(context, isAr ? 'العمرة' : 'Omra'),
            _drawerItem(context, isAr ? 'اتصل بنا' : 'Contact'),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.language),
              title: const Text('Language'),
              onTap: () {
                Navigator.pop(context);
                onChangeLanguage();
              },
            ),
          ],
        ),
      ),

      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/cover.jpg'),
            fit: BoxFit.fitWidth,
            alignment: Alignment.topCenter,
          ),
        ),
        child: Container(
          color: Colors.black.withOpacity(0.55),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 120),

                Text(
                  isAr
                      ? 'مرحبا بكم في منصة تعاون بين وكالات السياحة و السفر'
                      : 'Bienvenue Plateforme de collaboration entre agences de voyage',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                Text(
                  isAr
                      ? 'رحلات • فيزا • عمرة • إعلانات سياحية'
                      : 'Trips • Visas • Omra • Travel Ads',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 25),

                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LoginScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 14),
                  ),
                  child: const Text('تسجيل الدخول'),
                ),

                const SizedBox(height: 100),

                _sectionTitle(isAr ? 'من نحن' : 'À propos'),

                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    isAr
                        ? 'وكالة أزهري للسياحة و السفر تقدم خدمات متكاملة تشمل الرحلات، ملفات الفيزا، العمرة و الإعلانات السياحية.'
                        : 'Azhari Travel provides complete services including trips, visa files, Omra, and travel advertisements.',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),

                const SizedBox(height: 40),

                _sectionTitle(isAr ? 'خدماتنا' : 'Nos services'),

                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    alignment: WrapAlignment.center,
                    children: [
                      _serviceCard(context, Icons.campaign,
                          isAr ? 'إعلانات' : 'Annonces', const AdsScreen()),
                      _serviceCard(context, Icons.flight,
                          isAr ? 'رحلات' : 'Voyages', const TripsScreen()),
                      _serviceCard(context, Icons.assignment,
                          isAr ? 'فيزا' : 'Visas', const VisaScreen()),
                      _serviceCard(context, Icons.mosque,
                          isAr ? 'عمرة' : 'Omra', const OmraScreen()),
                    ],
                  ),
                ),

                const SizedBox(height: 60),

                // 👇 فقط هذا القسم تم تعديله
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(30),
                  color: Colors.black54,
                  child: Column(
                    children: [
                      _sectionTitle(isAr ? 'اتصل بنا' : 'Contactez-nous'),
                      const SizedBox(height: 10),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Expanded(
                            child: Text(
                              '📞 213560579577\n'
                                  '📧 AZHARI.OULEDDJELLAL@GMAIL.COM\n'
                                  '📍 شارع استقلال - أولاد جلال',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: 16, color: Colors.white),
                            ),
                          ),

                          const SizedBox(width: 15),

                          // 👇 زر تحميل دائري
                          GestureDetector(
                            onTap: _downloadApp,
                            child: Container(
                              width: 70,
                              height: 70,
                              decoration: const BoxDecoration(
                                color: Colors.orange,
                                shape: BoxShape.circle,
                              ),
                              child: const Center(
                                child: Text(
                                  'تحميل\nتطبيق',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _menuItem(BuildContext context, String title) {
    return TextButton(
      onPressed: () => _navigate(context, title),
      child: Text(title, style: const TextStyle(color: Colors.white)),
    );
  }

  Widget _drawerItem(BuildContext context, String title) {
    return ListTile(
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        _navigate(context, title);
      },
    );
  }

  void _navigate(BuildContext context, String title) {
    switch (title) {
      case 'من نحن':
      case 'À propos':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AboutUsScreen()),
        );
        break;

      case 'الإعلانات':
      case 'Annonces':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AdsScreen()),
        );
        break;

      case 'الرحلات':
      case 'Voyages':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const TripsScreen()),
        );
        break;

      case 'الفيزا':
      case 'Visas':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const VisaScreen()),
        );
        break;

      case 'العمرة':
      case 'Omra':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const OmraScreen()),
        );
        break;

      case 'اتصل بنا':
      case 'Contact':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ContactScreen()),
        );
        break;
    }
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.bold,
        color: Colors.orange,
      ),
    );
  }

  Widget _serviceCard(
      BuildContext context,
      IconData icon,
      String title,
      Widget page,
      ) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
      child: Container(
        width: 180,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 6)
          ],
        ),
        child: Column(
          children: [
            Icon(icon, size: 40, color: Colors.orange),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}