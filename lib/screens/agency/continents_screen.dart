import 'package:flutter/material.dart';
import 'countries_screen.dart';

class ContinentsScreen extends StatelessWidget {
  const ContinentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF3E0),
      appBar: AppBar(
        title: const Text(''),
        backgroundColor: Colors.orange,
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          itemCount: continents.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,          // 2 أعمدة
            crossAxisSpacing: 16,       // مسافة بين الأعمدة
            mainAxisSpacing: 16,        // مسافة بين الصفوف
            childAspectRatio: 3/2,      // نسبة العرض إلى الارتفاع لتكون متوسطة
          ),
          itemBuilder: (context, index) {
            final continent = continents[index];
            return ContinentCard(
              name: continent['name']!,
              image: continent['image']!,
            );
          },
        ),
      ),
    );
  }
}

// ===== بيانات القارات =====
final List<Map<String, String>> continents = [
  {'name': 'أوروبا', 'image': 'assets/images/europe.jpg'},
  {'name': 'آسيا', 'image': 'assets/images/asia.jpg'},
  {'name': 'إفريقيا', 'image': 'assets/images/africa.jpg'},
  {'name': 'أمريكا', 'image': 'assets/images/america.jpg'},
];

class ContinentCard extends StatelessWidget {
  final String name;
  final String image;

  const ContinentCard({super.key, required this.name, required this.image});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CountriesScreen(continent: name),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(image, fit: BoxFit.cover),
              Container(
                color: Colors.black.withOpacity(0.25), // لتوضيح النص
              ),
              Center(
                child: Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        color: Colors.black45,
                        offset: Offset(2, 2),
                        blurRadius: 4,
                      )
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}