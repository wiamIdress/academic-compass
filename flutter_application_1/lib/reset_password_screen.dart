// reset_password_screen.dart
import 'package:flutter/material.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("تعيين كلمة مرور جديدة", style: TextStyle(fontSize: 22)),
            const SizedBox(height: 20),
            const TextField(
                obscureText: true,
                decoration: InputDecoration(
                    labelText: "كلمة المرور الجديدة",
                    border: OutlineInputBorder())),
            const SizedBox(height: 15),
            const TextField(
                obscureText: true,
                decoration: InputDecoration(
                    labelText: "تأكيد كلمة المرور",
                    border: OutlineInputBorder())),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  // هنا يتم تحديث كلمة المرور ثم العودة للشاشة الرئيسية
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                child: const Text("تغيير كلمة المرور"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
