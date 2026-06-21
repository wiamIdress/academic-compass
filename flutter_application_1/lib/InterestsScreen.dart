// ignore_for_file: file_names
import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'LearningStyleScreen.dart'; // تأكدي من عمل Import لهذه الصفحة

class InterestsScreen extends StatefulWidget {
  const InterestsScreen({super.key});

  @override
  State<InterestsScreen> createState() => _InterestsScreenState();
}

class _InterestsScreenState extends State<InterestsScreen> {
  final List<Map<String, String>> _questions = [
    {
      "title": "البرمجة و التقنية",
      "subtitle": "هل تستمتع بحل المشكلات المنطقية وبناء التطبيقات الرقمية؟"
    },
    {"title": "الرياضيات و المنطق", "subtitle": "مدى شغفك بالأرقام والتحليل"},
    {
      "title": "الفيزياء و الهندسة",
      "subtitle": "فهم كيفية عمل الأشياء ميكانيكياً"
    },
    {
      "title": "الطب والعلوم الصحية",
      "subtitle": "الرغبة في فهم جسم الإنسان ومساعدة الآخرين طبياً"
    },
    {"title": "الكيمياء و الاحياء", "subtitle": "دراسة المادة والحياة"},
    {
      "title": "اللغات والآداب",
      "subtitle": "استكشاف الثقافات والتواصل العالمي"
    },
    {"title": "العلوم الإنسانية", "subtitle": "التاريخ, الفلسفة, علم الإجتماع"},
    {
      "title": "الاقتصاد و إدارة الأعمال",
      "subtitle": "الريادة, الإدارة, التخطيط المالي"
    },
    {"title": "الفنون", "subtitle": "رسم, موسيقى, تصميم"},
    {"title": "القانون و الحقوق", "subtitle": "هل تنجذب للقضايا القانونية؟"},
  ];

  final Map<int, int> _selectedValues = {};

  void _checkAndProceed() {
    if (_selectedValues.length == _questions.length) {
      // الانتقال للواجهة التالية
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const LearningStyleScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("يرجى الإجابة على جميع الأسئلة للمتابعة"),
          backgroundColor: Colors.red,
        ),
      );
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
            child: Text("ما هي اهتماماتك؟",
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
                Text("لا أهتم",
                    style: TextStyle(fontSize: 10, color: Colors.red)),
                Text("مهتم جداً",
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
