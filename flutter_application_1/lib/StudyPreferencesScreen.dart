// ignore_for_file: file_names, avoid_print, prefer_const_constructors, prefer_const_literals_to_create_immutables, curly_braces_in_flow_control_structures
import 'package:flutter/material.dart';
import 'home_screen.dart';
// تأكدي من استيراد ملف الواجهة الجديدة هنا
import 'ExpectedMajorScreen.dart';

class StudyPreferencesScreen extends StatefulWidget {
  const StudyPreferencesScreen({super.key});

  @override
  State<StudyPreferencesScreen> createState() => _StudyPreferencesScreenState();
}

class _StudyPreferencesScreenState extends State<StudyPreferencesScreen> {
  String? _studyAbroad; // هل تفكر في الدراسة في الخارج؟
  String? _privateUni; // هل تتقبل فكرة الدراسة في جامعة خاصة؟

  void _submitData() {
    if (_studyAbroad != null && _privateUni != null) {
      print("تم حفظ جميع البيانات: $_studyAbroad, $_privateUni");

      // الانتقال للواجهة التالية
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ExpectedMajorScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("يرجى تعبئة كافة الخيارات للمتابعة"),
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
                  const Text("شروط الدراسة",
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const Text(
                      "الخطوة الأخيرة: حدد تفضيلاتك لبيئة الدراسة والميزانية.",
                      style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 30),
                  _buildQuestion(
                      "هل تفكر في الدراسة في الخارج؟",
                      ["نعم ", "لا"],
                      _studyAbroad,
                      (val) => setState(() => _studyAbroad = val)),
                  _buildQuestion(
                      "هل تتقبل فكرة الدراسة في جامعة خاصة؟",
                      ["نعم", "لا", "حسب التخصص"],
                      _privateUni,
                      (val) => setState(() => _privateUni = val)),
                  const SizedBox(height: 20),
                  Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                        color: Colors.amber.shade50,
                        border: Border.all(color: Colors.amber),
                        borderRadius: BorderRadius.circular(10)),
                    child: Text(
                        "تأكد من مراجعة إجاباتك قبل الإرسال النهائي. سيقوم المرشد الأكاديمي بتحليل تفضيلاتك لتقديم أفضل 3 تخصصات مناسبة لك.",
                        textAlign: TextAlign.right,
                        style: TextStyle(fontSize: 14)),
                  ),
                ],
              ),
            ),
          ),
          // منطقة الأزرار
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
                    onPressed: _submitData,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1E438D)),
                    child: const Text("التالي",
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

  Widget _buildQuestion(String title, List<String> options, String? groupValue,
      Function(String?) onChanged) {
    return Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
      Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      ...options.map((option) => Card(
            margin: EdgeInsets.symmetric(vertical: 5),
            child: RadioListTile(
              title: Text(option, textAlign: TextAlign.right),
              value: option,
              groupValue: groupValue,
              onChanged: onChanged,
              controlAffinity: ListTileControlAffinity.trailing,
            ),
          )),
      SizedBox(height: 20),
    ]);
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: 1,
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
