import 'package:flutter/material.dart';
import 'home_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  // تعريف الـ Controller لالتقاط الاسم
  final TextEditingController _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 50),
        child: Column(
          children: [
            // تأكدي من أن مسار الصورة في pubspec.yaml صحيح
            Image.asset('assets/logo.png', width: 100, height: 100),
            const SizedBox(height: 20),
            const Text("إنشاء حساب جديد",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            const Text("ابدأ رحلتك الأكاديمية نحو مستقبل مشرق ✨",
                style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 30),

            // الحقول - قمنا بتعديل حقل الاسم ليمرر القيمة
            Padding(
              padding: const EdgeInsets.only(bottom: 15),
              child: TextField(
                controller: _nameController, // ربط الـ Controller هنا
                decoration: InputDecoration(
                  labelText: "الاسم الثلاثي",
                  prefixIcon: const Icon(Icons.person_outline),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),

            _buildTextField("البريد الإلكتروني", Icons.email_outlined),
            _buildTextField("رقم الهاتف", Icons.phone_outlined),
            _buildTextField("كلمة المرور", Icons.lock_outline,
                isPassword: true),
            _buildTextField("تأكيد كلمة المرور", Icons.lock_outline,
                isPassword: true),

            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E438D),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12))),
                onPressed: () {
                  // هنا يتم تمرير الاسم المدخل في الحقل
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (context) => HomeScreen(
                            userName: _nameController.text.isNotEmpty
                                ? _nameController.text
                                : "مستخدم جديد")),
                  );
                },
                child: const Text("إنشاء حساب",
                    style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("لديك حساب؟ تسجيل الدخول"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, IconData icon,
      {bool isPassword = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        obscureText: isPassword,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}
