import 'dart:async';
import 'package:flutter/material.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E438D),
      body: Column(
        children: [
          const SizedBox(height: 120), // مسافة من الأعلى
          // اللوجو الدائري
          ClipOval(
            child: Image.asset(
              'assets/logo.png',
              width: 250, // كبرنا الحجم
              height: 250,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 40), // مسافة بعد اللوجو
          const Text(
            "Academic Compass",
            style: TextStyle(
                fontSize: 32, color: Colors.white, fontWeight: FontWeight.bold),
          ),
          const Text(
            "البوصلة الأكاديمية",
            style: TextStyle(fontSize: 30, color: Colors.white),
          ),
          const Spacer(), // يدفع ما يلي للأسفل
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 50),
            child: LinearProgressIndicator(
              value: 0.5,
              backgroundColor: Colors.white24,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.amber),
            ),
          ),
          const SizedBox(height: 50),
          const Text(
            "GUIDED FUTURE",
            style: TextStyle(
                color: Colors.white70, letterSpacing: 2, fontSize: 14),
          ),
          const SizedBox(height: 200), // مسافة من الأسفل
        ],
      ),
    );
  }
}
