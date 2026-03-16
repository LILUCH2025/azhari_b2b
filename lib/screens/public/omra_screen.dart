import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../agency/omra_details_screen.dart';

class OmraScreen extends StatelessWidget {
  const OmraScreen({super.key});

  // 🔹 تحقق هل المستخدم وكالة
  Future<bool> isAgencyUser() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return false;

    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .get();

    if (!doc.exists) return false;

    final data = doc.data();
    return data != null && data['role'] == 'agency';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // صورة الخلفية
          SizedBox.expand(
            child: Image.asset(
              'assets/images/omra.jpg',
              fit: BoxFit.cover,
            ),
          ),

          // طبقة لون شبه شفاف لتسهيل القراءة
          Container(
            color: Colors.black.withOpacity(0.4),
          ),

          // محتوى الصفحة
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // العنوان
                const Text(
                  "✨ عمرة مع وكالة أزهري للسياحة والسفر",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 30),

                // البطاقة للنص التفصيلي
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.95),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black45,
                        offset: const Offset(0, 5),
                        blurRadius: 10,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: const Text(
                    """تتشرف وكالة أزهري للسياحة والسفر بدعوتكم لخوض تجربة روحانية مميزة إلى أطهر بقاع الأرض، حيث السكينة والطمأنينة بالقرب من بيت الله الحرام. إن رحلة العمرة ليست مجرد سفر، بل هي رحلة إيمانية عظيمة يجدد فيها المسلم إيمانه ويقترب فيها أكثر من خالقه، طالبًا الرحمة والمغفرة والقبول.

وانطلاقًا من حرصنا على خدمة ضيوف الرحمن، تعمل وكالة أزهري على تنظيم رحلات عمرة متميزة طيلة السنة، وخاصة عمرة رمضان المبارك وعمرة شوال وباقي أشهر السنة، ضمن برامج مدروسة بعناية تجمع بين الراحة، التنظيم المحكم، وجودة الخدمات.

نسعى في وكالة أزهري إلى أن تكون رحلتكم إلى الأراضي المقدسة تجربة روحانية فريدة، لذلك نحرص على توفير أفضل الظروف للمعتمرين من خلال خدمات متكاملة تشمل جميع مراحل الرحلة، ابتداءً من إجراءات السفر والتنظيم، مرورًا بحجز فنادق مريحة وقريبة من الحرم، وصولًا إلى توفير وسائل نقل مريحة ومرافقة دائمة طوال مدة الرحلة.

كما نولي اهتمامًا كبيرًا براحة المعتمرين وتسهيل أداء المناسك في أجواء إيمانية هادئة، حتى يتمكن كل معتمر من التفرغ للعبادة والعيش في أجواء مليئة بالخشوع والسكينة داخل الحرمين الشريفين.

إن ثقة عملائنا الكرام هي رأس مالنا الحقيقي، ولذلك نحرص دائمًا على تقديم أفضل الخدمات وأعلى مستويات التنظيم، لنكون عند حسن ظنكم ونرافقكم في هذه الرحلة المباركة إلى بيت الله الحرام.

نسأل الله أن يكتب لكم عمرة مقبولة وسعيًا مشكورًا وذنبًا مغفورًا، وأن يجعل هذه الرحلة بداية خير وبركة في حياتكم.""",
                    textAlign: TextAlign.justify,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800, // كتابة خشنة
                      color: Colors.black87,
                      height: 1.6,
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                // زر تفاصيل العمرة
                ElevatedButton(
                  onPressed: () async {
                    final isAgency = await isAgencyUser();
                    if (isAgency) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const OmraDetailsScreen(),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("هذه الصفحة مخصصة فقط للوكالات"),
                          duration: Duration(seconds: 2),
                          backgroundColor: Colors.redAccent,
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 50, vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'تفاصيل العمرة',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }
}