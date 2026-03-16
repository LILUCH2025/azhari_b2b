import 'package:flutter/material.dart';
import 'visa_files_screen.dart';

class CountriesScreen extends StatelessWidget {
  final String continent;
  const CountriesScreen({super.key, required this.continent});

  @override
  Widget build(BuildContext context) {
    // مثال بسيط لدول كل قارة
    final Map<String, List<String>> continentCountries = {
      'أوروبا': ['فرنسا', 'إيطاليا','بريطانيا','ألمانيا','بلجيكا'],
      'آسيا': ['السعودية', 'دبي', 'تركيا', 'الصين','ارذبيجان','تايلاند','قطر'],
      'إفريقيا': ['مصر', 'اثيوبيا', 'جيبوتي', 'كينيا'],
      'أمريكا': ['الولايات المتحدة', 'كندا', 'البرازيل', 'المكسيك'],
    };

    final countries = continentCountries[continent] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'دول $continent',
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
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: ListView.builder(
          itemCount: countries.length,
          itemBuilder: (_, index) {
            return Container(
              margin: const EdgeInsets.symmetric(vertical: 10),
              child: Card(
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                color: Colors.blue.shade700,
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 15,
                  ),
                  title: Center(
                    child: Text(
                      countries[index],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  trailing: const Icon(Icons.arrow_forward, color: Colors.white),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => VisaFilesScreen(country: countries[index]),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}