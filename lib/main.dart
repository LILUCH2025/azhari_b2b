import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'screens/public/home_screen.dart';
// لا داعي لاستدعاء image_upload_screen هنا لأنها ستستخدم في صفحات أخرى

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 🔹 Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const AzhariB2BApp());
}

class AzhariB2BApp extends StatefulWidget {
  const AzhariB2BApp({super.key});

  @override
  State<AzhariB2BApp> createState() => _AzhariB2BAppState();
}

class _AzhariB2BAppState extends State<AzhariB2BApp> {
  Locale _locale = const Locale('ar');

  void changeLanguage() {
    setState(() {
      _locale =
      _locale.languageCode == 'ar' ? const Locale('fr') : const Locale('ar');
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Azhari B2B',
      theme: ThemeData(primarySwatch: Colors.orange),
      locale: _locale,
      supportedLocales: const [
        Locale('ar'),
        Locale('fr'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: HomeScreen(
        onChangeLanguage: changeLanguage,
        isLoggedIn: true,
      ),
    );
  }
}