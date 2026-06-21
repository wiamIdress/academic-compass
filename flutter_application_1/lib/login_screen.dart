import 'package:flutter/material.dart';
import 'signup_screen.dart';
import 'forgot_password_email_screen.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // 1. تعريف المتحكم لالتقاط الاسم من حقل النص
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const SizedBox(height: 100),
              // تأكدي من مسار الصورة في مجلد الـ assets
              Image.asset('assets/logo.png', width: 120, height: 120),
              const SizedBox(height: 30),

              const Text("مرحباً بعودتك 👋",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              const Text("سجل دخولك للمتابعة في رحلتك الأكاديمية",
                  style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 40),

              // حقل الاسم (أضفناه ليكون ديناميكياً)
              TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: "الاسم",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.person_outline),
                ),
              ),
              const SizedBox(height: 20),

              // حقل البريد
              TextField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: "البريد الإلكتروني",
                  hintText: "example@mail.com",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.email_outlined),
                ),
              ),
              const SizedBox(height: 20),

              // حقل كلمة المرور
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "كلمة المرور",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.lock_outline),
                  suffixIcon: const Icon(Icons.visibility_off),
                ),
              ),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                const ForgotPasswordEmailScreen()),
                      );
                    },
                    child: const Text("نسيت كلمة المرور؟")),
              ),
              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E438D),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12))),
                  onPressed: () {
                    // 2. تمرير الاسم المدخل فعلياً إلى الصفحة التالية
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (context) => HomeScreen(
                              userName: _nameController.text.isNotEmpty
                                  ? _nameController.text
                                  : "زائر")), // إذا ترك الاسم فارغاً سيظهر "زائر"
                    );
                  },
                  child: const Text("تسجيل الدخول",
                      style: TextStyle(fontSize: 18, color: Colors.white)),
                ),
              ),

              TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const SignupScreen()),
                    );
                  },
                  child: const Text("ليس لديك حساب؟ سجل الآن")),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
