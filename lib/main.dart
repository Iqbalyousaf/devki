import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/login.dart';
import 'package:flutter_application_1/registed.dart';
import 'package:flutter_application_1/success.dart';
import 'package:firebase_messaging/firebase_messaging.dart'; // ✅ Added

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  debugPrint("📩 Background Message: ${message.messageId}");
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb) {
    await Firebase.initializeApp(
        options: const FirebaseOptions(
            apiKey: "AIzaSyCgvq5ur_2HXARUEvjY12Abjb1kHFhs0kQ",
            authDomain: "devki-42a2c.firebaseapp.com",
            projectId: "devki-42a2c",
            storageBucket: "devki-42a2c.firebasestorage.app",
            messagingSenderId: "489652340275",
            appId: "1:489652340275:web:bd6611b80a6d32c9b68546"));
  } else {
    await Firebase.initializeApp();
  }

  // ✅ Firebase Messaging Setup
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/login',
      routes: {
        '/login': (context) => LoginScreen(),
        '/register': (context) => RegisterScreen(),
        '/success': (context) => SuccessScreen(),
      },
    );
  }
}
