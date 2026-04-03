import 'package:flutter/material.dart';
import '../public/home_screen.dart';
import 'AdminCustomerMessagesScreen.dart';
import 'AdminMessagesScreen.dart';
import 'admin_add_omra_screen.dart';
import 'add_user_page.dart';
import 'users_list_page.dart';
import 'adminaddads.dart'; // صفحة الإعلانات
import 'AdminAddTripsScreen.dart'; // صفحة الرحلات

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      appBar: AppBar(
        title: const Text(
          'لوحة تحكم الأدمن',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepOrange,
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                _dashboardButton(
                  icon: Icons.add_circle_outline,
                  text: 'إضافة عرض عمرة',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AdminAddOmraScreen(),
                      ),
                    );
                  },
                ),

                _dashboardButton(
                  icon: Icons.image_outlined,
                  text: 'اضافة اعلان جديد',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AdminAddAdsScreen(),
                      ),
                    );
                  },
                ),

                _dashboardButton(
                  icon: Icons.flight_takeoff_outlined,
                  text: 'إدارة الرحلات',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AdminAddTripsScreen(),
                      ),
                    );
                  },
                ),

                _dashboardButton(
                  icon: Icons.apartment_outlined,
                  text: 'إضافة وكالة جديدة',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AddUserPage(),
                      ),
                    );
                  },
                ),

                _dashboardButton(
                  icon: Icons.people_alt_outlined,
                  text: 'عرض المستخدمين',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const UsersListPage(),
                      ),
                    );
                  },
                ),
                _dashboardButton(
                  icon: Icons.message_outlined,
                  text: 'رسائل الزبائن',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AdminCustomerMessagesScreen(),
                      ),
                    );
                  },
                ),

                _dashboardButton(
                  icon: Icons.message_outlined,
                  text: 'الرسائل',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AdminMessagesScreen(),
                      ),
                    );
                  },
                ),
                _dashboardButton(
                  icon: Icons.logout,
                  text: 'تسجيل الخروج',
                  onPressed: () {
                    // هنا يمكن إضافة أي عملية تسجيل خروج إذا كنت تستخدم Firebase Auth
                    // FirebaseAuth.instance.signOut();

                    // ثم إعادة التوجيه للصفحة الرئيسية
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => HomeScreen(
                          onChangeLanguage: () {}, // أو دالة التحكم في اللغة عندك
                          isLoggedIn: false,       // بعد تسجيل الخروج
                        ),
                      ),
                          (route) => false,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _dashboardButton({
    required IconData icon,
    required String text,
    required VoidCallback onPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.deepOrange,
          elevation: 5,
          minimumSize: const Size(double.infinity, 60),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        onPressed: onPressed,
        icon: Icon(icon, size: 28, color: Colors.white),
        label: Text(
          text,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}