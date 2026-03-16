import 'package:flutter/material.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double imageSize = screenWidth * 0.6; // 60% من عرض الشاشة

    return Scaffold(
      backgroundColor: const Color(0xFFFFF3E0),
      appBar: AppBar(
        title: const Text('من نحن'),
        backgroundColor: Colors.orange,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              // ===== عنوان وكلام ترحيبي =====
              Text(
                'مرحبا بكم في وكالة أزهري للسياحة والسفر',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: Colors.orange,
                ),
              ),

              const SizedBox(height: 16),

              Text(
                'نقدم أفضل الخدمات السياحية للسفر داخل وخارج الجزائر '
                    'مع التزام كامل بالجودة وراحة عملائنا.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 25),

              // ===== صورة خارج الوكالة (مربعة 60%) =====
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  'assets/images/outside_agency.jpg',
                  height: imageSize,
                  width: imageSize,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 25),

              // ===== كلام عن الوكالة =====
              Text(
                'وكالة أزهري للسياحة والسفر تقع في شارع استقلال، أولاد جلال، بسكرة. '
                    'تقدم مجموعة متكاملة من الخدمات: تنظيم الرحلات، حجز الطيران، استخراج التأشيرات، وحجز الفنادق. '
                    'تتميز الوكالة بالاحترافية والاهتمام بالعملاء لضمان تجربة سفر ممتعة ومريحة.',
                textAlign: TextAlign.justify,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 25),

              // ===== صورة داخل الوكالة (مربعة 60%) =====
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  'assets/images/inside_agency.jpg',
                  height: imageSize,
                  width: imageSize,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 25),

              // ===== تفاصيل إضافية عن الخدمات =====
              Text(
                'خدماتنا تشمل:\n'
                    '- حجز تذاكر الطيران\n'
                    '- تنظيم الرحلات السياحية\n'
                    '- استخراج التأشيرات\n'
                    '- حجز الفنادق\n'
                    '- التعاون مع وكالات أخرى',
                textAlign: TextAlign.start,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 25),

              // ===== رسالة ختامية =====
              Text(
                'زورونا لتجربة سفر لا تُنسى مع وكالة أزهري للسياحة والسفر 🤍',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: Colors.orange.shade800,
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}