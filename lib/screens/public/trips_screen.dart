import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../agency/TripDetailsScreen.dart'; // تأكدي من مسار الصفحة صحيح

class TripsScreen extends StatefulWidget {
  const TripsScreen({super.key});

  @override
  State<TripsScreen> createState() => _TripsScreenState();
}

class _TripsScreenState extends State<TripsScreen> {
  bool? isAgencyUser; // null = loading

  @override
  void initState() {
    super.initState();
    checkAgency();
  }

  Future<void> checkAgency() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      setState(() => isAgencyUser = false);
      return;
    }

    final doc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
    if (doc.exists && doc.data()?['role'] == 'agency') {
      setState(() => isAgencyUser = true);
    } else {
      setState(() => isAgencyUser = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isAr = Localizations.localeOf(context).languageCode == 'ar';

    final List<String> trips = [
      isAr ? 'رحلة إلى تونس' : 'Trip to Tunisia',
      isAr ? 'رحلة إلى ماليزيا' : 'Trip to Malaysia',
      isAr ? 'رحلة إلى زنجبار  ' : 'Trip to Zanzibar',
      isAr ? 'رحلة إلى أنطاليا' : 'Trip to Antalya',
      isAr ? 'رحلة إلى إسطنبول' : 'Trip to Istanbul',
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isAr ? 'الرحلات' : 'Trips',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepOrangeAccent,
        elevation: 3,
      ),
      body: Stack(
        children: [
          // الصورة كخلفية
          Positioned.fill(
            child: Image.asset(
              'assets/voyage.jpg', // ضعي الصورة في assets
              fit: BoxFit.cover,
            ),
          ),

          // المحتوى فوق الخلفية
          Container(
            color: Colors.white.withOpacity(0.85), // طبقة شفافة لتوضيح النصوص
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // نص ترحيبي
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.deepOrange.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    isAr
                        ? 'مرحبًا بك في صفحة رحلات وكالة أزهري! استمتع بمشاهدة رحلاتنا المميزة.'
                        : 'Welcome to Azhari Travel trips! Enjoy our exciting trips.',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // قائمة الرحلات
                Expanded(
                  child: ListView.builder(
                    itemCount: trips.length,
                    itemBuilder: (context, index) {
                      return Card(
                        elevation: 6,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        margin: const EdgeInsets.symmetric(vertical: 10),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.orange.shade50, Colors.orange.shade100],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
                          alignment: Alignment.center,
                          child: Text(
                            trips[index],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.orange.shade700,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 20),

                // زر التفاصيل
                isAgencyUser == null
                    ? const CircularProgressIndicator()
                    : SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      elevation: 5,
                    ),
                    onPressed: () {
                      if (isAgencyUser == true) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const TripDetailsScreen()),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(isAr
                                ? 'الرجاء تسجيل الدخول أولاً'
                                : 'Please login first'),
                            backgroundColor: Colors.black87,
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      }
                    },
                    child: Text(isAr ? 'تفاصيل الرحلات' : 'Trips Details'),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}