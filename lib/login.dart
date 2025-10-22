import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_1/server/get_server_key.dart';
import 'dashbord_screen.dart';
import 'registed.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();

    // Foreground notification listener
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print("📩 Foreground me notification aaya: ${message.notification?.title}");
    });

    // Notification click listener
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print("📂 Notification click hua, data: ${message.data}");
    });
  }

  /// ✅ Ye function login ke baad notification send karega
  Future<void> _sendLoginNotification(String serverKey) async {
    try {
      String? token = await FirebaseMessaging.instance.getToken();
      if (token == null) {
        print("❌ FCM token nahi mila");
        return;
      }

      print("📱 Login user ka FCM Token: $token");

      var response = await http.post(
        Uri.parse('https://fcm.googleapis.com/fcm/send'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $serverKey', // ✅ Legacy key hata kar Bearer
        },
        body: jsonEncode({
          'to': token,
          'notification': {
            'title': 'Login Successful',
            'body': 'You have successfully logged in!',
          },
          'priority': 'high',
          'data': {
            'click_action': 'FLUTTER_NOTIFICATION_CLICK',
            'type': 'login',
          }
        }),
      );

      print("📨 Notification response: ${response.body}");
    } catch (e) {
      print("❌ Notification error: $e");
    }
  }

  Future<void> _login(BuildContext context) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _usernameController.text.trim(),
        password: _passwordController.text.trim(),
      );

      // ✅ Pehle server key le lo
      final serverKey = await GetServerKey().getServerKeyToken();
      print("🔥 Server Key: $serverKey");

      // ✅ Notification bhejo
      await _sendLoginNotification(serverKey);

      // ✅ Navigate to Dashboard
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => DashboardScreen()),
      );
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? "Login failed")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWeb = screenWidth > 600;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(isWeb ? 40.0 : 20.0),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: isWeb ? 500 : double.infinity,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "DAVKI",
                  style: TextStyle(
                    fontSize: isWeb ? 50 : 40,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                SizedBox(height: isWeb ? 30 : 20),
                Text(
                  "Live Log",
                  style: TextStyle(
                    fontSize: isWeb ? 22 : 18,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: isWeb ? 50 : 40),

                TextField(
                  controller: _usernameController,
                  decoration: InputDecoration(
                    labelText: "Email",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                    contentPadding: EdgeInsets.symmetric(
                      vertical: isWeb ? 18 : 14,
                      horizontal: 15,
                    ),
                  ),
                ),
                SizedBox(height: isWeb ? 25 : 20),

                TextField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "Password",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock),
                    contentPadding: EdgeInsets.symmetric(
                      vertical: isWeb ? 18 : 14,
                      horizontal: 15,
                    ),
                  ),
                ),
                SizedBox(height: isWeb ? 40 : 30),

                ElevatedButton(
                  onPressed: () => _login(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: EdgeInsets.symmetric(
                      horizontal: isWeb ? 70 : 50,
                      vertical: isWeb ? 18 : 15,
                    ),
                  ),
                  child: Text(
                    "Login",
                    style: TextStyle(
                      fontSize: isWeb ? 20 : 18,
                    ),
                  ),
                ),
                SizedBox(height: isWeb ? 30 : 20),

                TextButton(
                  onPressed: () {
                    print("Forgot Password clicked");
                  },
                  child: Text(
                    "Forgot Password",
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: isWeb ? 18 : 16,
                    ),
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Don’t have an account?'),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) => RegisterScreen()),
                        );
                      },
                      child: Text(
                        "Register",
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: isWeb ? 18 : 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
