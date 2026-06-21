// ignore_for_file: file_names, avoid_print, prefer_const_constructors, prefer_const_literals_to_create_immutables, curly_braces_in_flow_control_structures
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'home_screen.dart';
import 'StudyPreferencesScreen.dart';

class AcademicGradesScreen extends StatefulWidget {
  const AcademicGradesScreen({super.key});

  @override
  State<AcademicGradesScreen> createState() => _AcademicGradesScreenState();
}

class _AcademicGradesScreenState extends State<AcademicGradesScreen> {
  final Map<String, TextEditingController> _controllers = {
    "الرياضيات": TextEditingController(),
    "الفيزياء": TextEditingController(),
    "الكيمياء": TextEditingController(),
    "اللغة العربية": TextEditingController(),
    "اللغة الأجنبية": TextEditingController(),
  };

  void _validateAndProceed() {
    bool allValid = true;
    for (var controller in _controllers.values) {
      int? val = int.tryParse(controller.text);
      if (val == null || val < 0 || val > 100) {
        allValid = false;
        break;
      }
    }

    if (allValid) {
      print("تم حفظ الدرجات بنجاح");
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const StudyPreferencesScreen()),
      ); // أضيفي هنا Navigator.push للواجهة التالية
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("يرجى إدخال درجات صحيحة (أرقام فقط) بين 0 و 100"),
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
                  const Text("الدرجات الأكاديمية",
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const Text(
                      "يرجى إدخال درجاتك النهائية للمواد التالية (من 0 إلى 100) لمساعدتنا في تحليل توافقك الأكاديمي.",
                      textAlign: TextAlign.right,
                      style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 20),
                  ..._controllers.keys
                      .map((subject) => _buildGradeField(subject)),
                  const SizedBox(height: 20),
                  // مربع النص التوضيحي (مكان الصورة في الصورة 5)
                  Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                        color: Color(0xFF1E438D),
                        borderRadius: BorderRadius.circular(10)),
                    child: Text(
                        "دقتك في إدخال الدرجات تساعدنا في تقديم توصيات أفضل لمستقبلك.",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ),
          ),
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
                    onPressed: _validateAndProceed,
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
      bottomNavigationBar: BottomNavigationBar(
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
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "البروفايل"),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "الرئيسية"),
          BottomNavigationBarItem(icon: Icon(Icons.logout), label: "خروج"),
        ],
      ),
    );
  }

  Widget _buildGradeField(String subject) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: 80,
              child: TextField(
                controller: _controllers[subject],
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                    hintText: "0",
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.zero),
              ),
            ),
            Text(subject,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
