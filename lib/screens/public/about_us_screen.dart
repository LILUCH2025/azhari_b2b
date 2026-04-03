import 'package:flutter/material.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double imageWidth = screenWidth * 0.4; // الصورة تأخذ 40% من عرض الشاشة
    double textWidth = screenWidth * 0.55; // النص يأخذ 55% من عرض الشاشة

    return Scaffold(
      backgroundColor: Colors.orange.shade300, // خلفية برتقالية
      appBar: AppBar(
        title: const Text('من نحن'),
        backgroundColor: Colors.orange.shade900,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [

              // ===== نص ترحيبي كبير =====
              Text(
                'مرحباً بكم في وكالة أزهري للسياحة والسفر!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      color: Colors.black45,
                      offset: Offset(2, 2),
                      blurRadius: 4,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              Text(
                'نقدم لكم تجربة سفر استثنائية داخل وخارج الجزائر، مع اهتمام كامل بالراحة والجودة والتميز في جميع خدماتنا.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 30),

              // ===== صف 1: صورة على اليمين + نص موسع على اليسار =====
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // النص على اليسار
                  SizedBox(
                    width: textWidth,
                    child: Text(
                      'تُعد وكالة أزهري للسياحة والسفر إحدى أبرز الوكالات المعتمدة في ولاية أولاد جلال، '
                          'حيث ننطلق برؤية واضحة تهدف إلى تقديم خدمات سياحية عالية الجودة وبأسلوب يجمع بين الاحترافية، الدقة، والراحة التامة لعملائنا.\n\n'
                          'منذ تأسيس الوكالة، سعينا إلى بناء اسم قوي وثقة متينة لدى المسافر الجزائري، من خلال توفير حلول سفر متكاملة تلائم كل الاحتياجات وتناسب جميع الفئات.\n\n'
                          '🌍 رؤيتنا\n'
                          'نطمح في وكالة أزهري إلى أن نكون الوجهة الأولى لكل من يبحث عن تجربة سفر آمنة، سهلة، ومنظمة. '
                          'نعمل يوميًا على تطوير خدماتنا، توسيع شبكتنا، ومواكبة أحدث المعايير العالمية في مجال السياحة.\n\n'
                          '🛫 خدماتنا\n'
                          'نقدّم في وكالة أزهري مجموعة واسعة من الخدمات، تشمل:\n'
                          '- تنظيم الرحلات السياحية الدولية والداخلية وفق برامج مدروسة ومصممة بعناية.\n'
                          '- حجز تذاكر الطيران بأفضل الأسعار وبالتعاون مع كبرى شركات الطيران.\n'
                          '- تسهيل استخراج التأشيرات (Visa) ومعالجة الملفات بكل دقة واحترافية.\n'
                          '- حجز الفنادق والمنتجعات في مختلف الدول، مع توفير خيارات متعددة تناسب ميزانيتكم.\n'
                          '- تنظيم عمرات رمضان، شوال، وموسم كامل مع مواكبة دقيقة طيلة الرحلة، شروحات، ومرافقة ميدانية.\n'
                          '- خدمات سياحية خاصة مثل تنظيم رحلات شهر العسل، رحلات عائلية، ورحلات شبابية مميزة.',
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),

                  // الصورة على اليمين
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      'assets/images/inside_agency.jpg',
                      width: imageWidth,
                      height: imageWidth * 1.3,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),
              Divider(color: Colors.white, thickness: 2),
              const SizedBox(height: 20),

              // ===== صف 2: صورة على اليسار + نص الالتزام والخدمات =====
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // الصورة على اليسار
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      'assets/images/outside_agency.jpg',
                      width: imageWidth,
                      height: imageWidth * 1.3,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 16),

                  // النص على اليمين
                  SizedBox(
                    width: textWidth,
                    child: Text(
                      '🤝 التزامنا\n'
                          'نلتزم في وكالة أزهري بأن يكون الزبون محور اهتمامنا، فنحن نرافقه خطوة بخطوة، بداية من طلب المعلومات، مرورًا بالحجز، انتهاءً بتجربته داخل البلد الذي يقصده.\n'
                          'نهدف دائمًا إلى ضمان:\n'
                          '- أعلى درجات الراحة.\n'
                          '- أفضل مستوى من الخدمة.\n'
                          '- أسعار تنافسية.\n'
                          '- متابعة مستمرة قبل وأثناء وبعد السفر.\n\n'
                          '🕌 تخصصنا في تنظيم العمرة\n'
                          'تُعتبر وكالة أزهري وجهة موثوقة لسفر العمرة، حيث نوفر برامج منظمة تشمل:\n'
                          '- الإقامة المريحة في فنادق قريبة من الحرم.\n'
                          '- النقل المكيف والمريح.\n'
                          '- مرافقة طوال مدة الرحلة.\n'
                          '- أسعار مدروسة تناسب العائلات، الأزواج، والشباب.\n\n'
                          '⭐ لماذا نختار وكالة أزهري؟\n'
                          '- لأننا نجمع بين الخبرة، الاحترافية، والصدق.\n'
                          '- لأننا نوفر حلول سفر متكاملة في مكان واحد.\n'
                          '- لأننا نقدّم دعماً مستمراً ومسؤولية في التعامل.\n'
                          '- ولأن رضا زبائننا هو رأس مالنا الحقيقي.',
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // ===== رسالة ختامية =====
              Text(
                'زورونا لتجربة سفر لا تُنسى مع وكالة أزهري للسياحة والسفر 🤍',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: Colors.orange.shade900,
                  shadows: [
                    Shadow(
                      color: Colors.black38,
                      offset: Offset(1, 1),
                      blurRadius: 3,
                    ),
                  ],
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