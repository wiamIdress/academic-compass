// forgot_password_otp_screen.dart
import 'package:flutter/material.dart';
import 'reset_password_screen.dart';

class ForgotPasswordOTPScreen extends StatelessWidget {
  const ForgotPasswordOTPScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("رمز التحقق", style: TextStyle(fontSize: 24)),
            const Text("يرجى إدخال الرمز المكون من 4 أرقام"),
            const SizedBox(height: 30),
            // هنا نضع 4 حقول صغيرة للإدخال
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(
                  4,
                  (index) => const SizedBox(
                      width: 50,
                      child: TextField(
                          textAlign: TextAlign.center,
                          decoration:
                              InputDecoration(border: OutlineInputBorder())))),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const ResetPasswordScreen())),
              child: const Text("تحقق"),
            ),
          ],
        ),
      ),
    );
  }
}
