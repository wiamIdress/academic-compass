// forgot_password_email_screen.dart
import 'package:flutter/material.dart';
import 'forgot_password_otp_screen.dart';

class ForgotPasswordEmailScreen extends StatelessWidget {
  const ForgotPasswordEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.compass_calibration, size: 80, color: Colors.blue),
            const Text("نسيت كلمة المرور؟",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Text("أدخل بريدك الإلكتروني وسنرسل لك رمزاً"),
            const SizedBox(height: 30),
            TextField(
                decoration: InputDecoration(
                    labelText: "البريد الإلكتروني",
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)))),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const ForgotPasswordOTPScreen())),
                child: const Text("إرسال الرمز"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
