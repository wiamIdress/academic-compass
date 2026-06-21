// ignore_for_file: file_names, avoid_print

import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'PersonalValuesScreen.dart';

class LearningStyleScreen extends StatefulWidget {
  const LearningStyleScreen({super.key});

  @override
  State<LearningStyleScreen> createState() => _LearningStyleScreenState();
}

class _LearningStyleScreenState extends State<LearningStyleScreen> {
  final List<Map<String, String>> _questions = [
    {"title": "التعلم النظري", "subtitle": "أفضل الدراسة النظرية على العملية"},
    {"title": "حل المشكلات", "subtitle": "أستمتع بحل المسائل المعقدة "},
    {
      "title": "العمل الرقمي",
      "subtitle": "أفضل العمل مع الناس أكثر من العمل مع الحاسوب"
    },
    {
      "title": "ضغط العمل",
      "subtitle": "أتحمل ضغط الدراسة العالي إذا كان التخصص أحبه "
    },
    {
      "title": "المسارات المهنية",
      "subtitle": "أميل للاستقرار الوظيفي أكثر من المغامرة"
    },
  ];

  final Map<int, int> _selectedValues = {};

  void _checkAndProceed() {
    if (_selectedValues.length == _questions.length) {
      print("تم حفظ إجابات نمط التعلم: $_selectedValues");
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) =>
                  const PersonalValuesScreen())); // يمكنكِ هنا إضافة Navigator.push للانتقال للواجهة التالية
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("يرجى الإجابة على جميع الأسئلة للمتابعة"),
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
          const Padding(
            padding: EdgeInsets.all(20.0),
            child: Text("نمط التعلم الخاص بك",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _questions.length,
              itemBuilder: (context, index) => _buildScaleQuestion(index),
            ),
          ),
          _buildActionButtons(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 2) {
            Navigator.of(context).popUntil((route) => route.isFirst);
          } else {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                  builder: (context) => HomeScreen(
                      userName: "اسم المستخدم", initialIndex: index)),
              (route) => false,
            );
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "البروفايل"),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "الرئيسية"),
          BottomNavigationBarItem(icon: Icon(Icons.logout), label: "خروج"),
        ],
      ),
    );
  }

  Widget _buildScaleQuestion(int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Text(_questions[index]['title']!,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(_questions[index]['subtitle']!,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(5, (i) {
                int value = i + 1;
                bool isSelected = _selectedValues[index] == value;
                return GestureDetector(
                  onTap: () => setState(() => _selectedValues[index] = value),
                  child: CircleAvatar(
                    backgroundColor:
                        isSelected ? const Color(0xFF1E438D) : Colors.grey[200],
                    child: Text("$value",
                        style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black)),
                  ),
                );
              }),
            ),
            const SizedBox(height: 8),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("الأقل تفضيلاً",
                    style: TextStyle(fontSize: 10, color: Colors.red)),
                Text("الأكثر تفضيلاً",
                    style: TextStyle(fontSize: 10, color: Colors.green)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Expanded(
              child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("السابق"))),
          const SizedBox(width: 10),
          Expanded(
              child: ElevatedButton(
                  onPressed: _checkAndProceed,
                  style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E438D)),
                  child: const Text("التالي",
                      style: TextStyle(color: Colors.white)))),
        ],
      ),
    );
  }
}
