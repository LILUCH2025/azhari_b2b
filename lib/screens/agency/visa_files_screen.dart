import 'package:flutter/material.dart';

class VisaFilesScreen extends StatelessWidget {
  final String country;

  const VisaFilesScreen({super.key, required this.country});

  // 🔹 خريطة الدول مع اسم الصورة بصيغة JPG فقط
  static const Map<String, String> countryImages = {
    'فرنسا': 'france.jpg',
    'إيطاليا': 'italy.jpg',
    'بلجيكا': 'belgique.jpg',
    'بريطانيا': 'bertagne.jpg',
    'ألمانيا': 'germany.jpg',
    'السعودية': 'saudi.jpg',
    'الصين': 'lachine.jpg',
    'دبي': 'uae.jpg',
    'تركيا': 'turkey.jpg',
    'ارذبيجان': 'azerbaidjan.jpg',
    'قطر': 'qatar.jpg',
    'تايلاندا': 'thailande.jpg',
    'مصر': 'egypt.jpg',
    'كينيا': 'kenya.jpg',
    'جيبوتي': 'djibouti.jpg',
    'اثيوبيا': 'armenie.jpg',
    'الولايات المتحدة': 'usa.jpg',
    'كندا': 'canada.jpg',
    'البرازيل': 'brazil.jpg',
    'المكسيك': 'mexique.jpg',
  };

  @override
  Widget build(BuildContext context) {
    // 🔹 اختر صورة الدولة أو الصورة الافتراضية
    String imageName = countryImages[country] ?? 'default.jpg';

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "ملف فيزا $country",
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        backgroundColor: const Color(0xFF0D47A1), // أزرق غامق
        centerTitle: true,
        elevation: 5,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: InteractiveViewer(
            panEnabled: true,
            minScale: 0.5,
            maxScale: 3.0,
            child: Image.asset(
              "assets/images/$imageName",
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                // 🔹 لو الصورة مش موجودة
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error, size: 60, color: Colors.red),
                    const SizedBox(height: 10),
                    Text(
                      'الصورة غير متوفرة',
                      style: TextStyle(fontSize: 18, color: Colors.black54),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}