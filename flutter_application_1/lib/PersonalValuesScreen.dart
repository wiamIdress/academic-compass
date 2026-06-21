// ignore_for_file: avoid_print, file_names

import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'SpecializationScreen.dart'; // تأكدي أن هذا المسار صحيح وموجود في نفس المجلد

class PersonalValuesScreen extends StatefulWidget {
  const PersonalValuesScreen({super.key});

  @override
  State<PersonalValuesScreen> createState() => _PersonalValuesScreenState();
}

class _PersonalValuesScreenState extends State<PersonalValuesScreen> {
  final List<Map<String, String>> _values = [
    {
      "title": "ترتيب أهمية الدخل الجيد بالنسبة لك",
      "subtitle": "تحقيق الاستقلال المالي والقدرة على عيش حياة مريحة."
    },
    {
      "title": "ترتيب أهمية المكانة الاجتماعية",
      "subtitle": "الحصول على تقدير واحترام المجتمع."
    },
    {
      "title": "ترتيب أهمية العمل في مجال تحبه",
      "subtitle": "العمل في مجال تحبه وتستمتع به."
    },
    {
      "title": "ترتيب أهمية الاستقرار الوظيفي",
      "subtitle": "ضمان استمرارية العمل والأمان الوظيفي."
    },
  ];

  final Map<int, int> _selectedValues = {};

  void _checkAndProceed() {
    if (_selectedValues.length == _values.length) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const SpecializationScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("يرجى اختيار التقييم لجميع القيم للمتابعة"),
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
            child: Text("القيم المهنية والشخصية",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _values.length,
              itemBuilder: (context, index) => _buildScaleQuestion(index),
            ),
          ),
          _buildActionButtons(),
        ],
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildScaleQuestion(int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Text(_values[index]['title']!,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(_values[index]['subtitle']!,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(4, (i) {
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
                Text("الأكثر أهمية",
                    style: TextStyle(fontSize: 10, color: Colors.green)),
                Text("الأقل أهمية",
                    style: TextStyle(fontSize: 10, color: Colors.red)),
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
              child:
                  const Text("التالي", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: 1,
      type: BottomNavigationBarType.fixed,
      onTap: (index) {
        if (index == 2) {
          Navigator.of(context).popUntil((route) => route.isFirst);
        } else {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    HomeScreen(userName: "اسم المستخدم", initialIndex: index)),
            (route) => false,
          );
        }
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.person), label: "البروفايل"),
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "الرئيسية"),
        BottomNavigationBarItem(icon: Icon(Icons.logout), label: "خروج"),
      ],
    );
  }
}
