import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  // روابط وسائل التواصل
  final String facebookUrl =
      'https://www.facebook.com/share/14Sez1MSK8y/?mibextid=wwXIfr';
  final String instagramUrl =
      'https://www.instagram.com/_azhari_ouleddjellal_?igsh=MXFvbnVlbHlpenF3Nw==';
  final String mapsUrl =
      'https://maps.app.goo.gl/XAivjnYRwHcmdssK7';

  void _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      debugPrint('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isAr = Localizations.localeOf(context).languageCode == 'ar';
    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 30),

              // العنوان فوق الشعار
              Text(
                isAr ? 'اتصل بنا' : 'Contact Us',
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepOrange,
                ),
              ),

              const SizedBox(height: 20),

              // شعار كبير وواضح
              Center(
                child: Image.asset(
                  'assets/images/logo.png',
                  height: 180, // كبير وواضح
                ),
              ),

              const SizedBox(height: 40),

              // بطاقة المعلومات
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    colors: [Colors.orange.shade100, Colors.orange.shade300],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.orange.withOpacity(0.2),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      '📞 2135605579577',
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '📧 azhari.ouleddjellal@gmail.com',
                      style: const TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      isAr
                          ? 'يمكنك التواصل معنا لأي استفسار أو حجز رحلات.'
                          : 'You can contact us for any inquiries or trip bookings.',
                      style: const TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 25),

                    // أزرار التواصل
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _socialButton(Icons.facebook, Colors.blue, facebookUrl),
                        const SizedBox(width: 25),
                        _socialButton(Icons.camera_alt, Colors.pink, instagramUrl),
                        const SizedBox(width: 25),
                        _socialButton(Icons.location_on, Colors.red, mapsUrl),
                      ],
                    ),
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

  // زر تواصل اجتماعي دائري وجميل
  Widget _socialButton(IconData icon, Color color, String url) {
    return GestureDetector(
      onTap: () => _launchUrl(url),
      child: Container(
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.5),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        padding: const EdgeInsets.all(15),
        child: Icon(
          icon,
          color: Colors.white,
          size: 28,
        ),
      ),
    );
  }
}
