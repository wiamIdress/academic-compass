// ignore_for_file: file_names, unused_import, prefer_const_constructors, avoid_print, prefer_const_literals_to_create_immutables, curly_braces_in_flow_control_structures

import 'package:flutter/material.dart';
import 'home_screen.dart';

class ExpectedMajorScreen extends StatefulWidget {
  const ExpectedMajorScreen({super.key});

  @override
  State<ExpectedMajorScreen> createState() => _ExpectedMajorScreenState();
}

class _ExpectedMajorScreenState extends State<ExpectedMajorScreen> {
  String? _selectedMajor;
  final List<String> _majors = [
    "غير معروف",
    "طبي",
    "هندسي",
    "معلوماتية",
    "اقتصاد",
    "حقوق",
    "علوم إنسانية",
    "فنون",
    "أخرى"
  ];

  void _submitFinal() {
    if (_selectedMajor != null) {
      print("تم اختيار التخصص: $_selectedMajor");
      // هنا يتم الانتقال لواجهة عرض النتائج النهائية
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("يرجى اختيار التخصص المتوقع للمتابعة"),
        backgroundColor: Colors.red,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Academic Compass"), centerTitle: true),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text("التخصص المتوقع",
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  const Text(
                      "ما هو التخصص الذي تتوقع أن يقع عليه الاختيار النهائي؟",
                      textAlign: TextAlign.right,
                      style: TextStyle(fontSize: 16)),
                  const Text(
                      "بناءً على تفضيلاتك وظروفك، ما هو التوقع الشخصي لنتيجتك؟",
                      textAlign: TextAlign.right,
                      style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 30),

                  // قائمة اختيار التخصص
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                        labelText: "اختر التخصص", border: OutlineInputBorder()),
                    value: _selectedMajor,
                    items: _majors
                        .map((major) =>
                            DropdownMenuItem(value: major, child: Text(major)))
                        .toList(),
                    onChanged: (val) => setState(() => _selectedMajor = val),
                  ),

                  const SizedBox(height: 30),
                  // المربع التوضيحي
                  Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                        color: Colors.amber.shade50,
                        border: Border.all(color: Colors.amber),
                        borderRadius: BorderRadius.circular(10)),
                    child: Row(
                      children: [
                        Icon(Icons.lightbulb_outline,
                            color: Colors.amber.shade900),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                              "يساعدنا هذا التوقع في مقارنة رؤيتك الشخصية مع التحليل البرمجي لمهاراتك لتقديم نصيحة أكثر دقة.",
                              textAlign: TextAlign.right,
                              style: TextStyle(fontSize: 14)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // الأزرار السفلية
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)]),
            child: Row(
              children: [
                Expanded(
                    child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("السابق"))),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _submitFinal,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1E438D)),
                    child: const Text("إرسال النهائي",
                        style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: 1, // تم ضبطه ليتناسب مع "الرئيسية" كما في الشاشات السابقة
      type: BottomNavigationBarType.fixed,
      onTap: (index) {
        if (index == 2)
          Navigator.of(context).popUntil((route) => route.isFirst);
        else
          Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                  builder: (context) => HomeScreen(
                      userName: "اسم المستخدم", initialIndex: index)),
              (route) => false);
      },
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.person), label: "البروفايل"),
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "الرئيسية"),
        BottomNavigationBarItem(icon: Icon(Icons.logout), label: "خروج"),
      ],
    );
  }
}
