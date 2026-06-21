// ignore_for_file: file_names, avoid_print, prefer_const_constructors, prefer_const_literals_to_create_immutables
import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'AcademicGradesScreen.dart';

class FamilyInfluenceScreen extends StatefulWidget {
  const FamilyInfluenceScreen({super.key});

  @override
  State<FamilyInfluenceScreen> createState() => _FamilyInfluenceScreenState();
}

class _FamilyInfluenceScreenState extends State<FamilyInfluenceScreen> {
  final List<String> _specializations = [
    "طبي",
    "هندسي",
    "معلوماتية",
    "اقتصاد",
    "حقوق",
    "علوم إنسانية",
    "فنون",
    "أخرى"
  ];
  final List<String> _complianceReasons = [
    "حرصهم على المكانة الاجتماعية",
    "حرصهم على الكسب المادي",
    "التوافق مع اختصاص أحد أفراد العائلة",
    "استشارتهم لشخص خارج العائلة"
  ];

  String? _parentPreferredSpec,
      _reason,
      _willingnessToComply,
      _financialAbility;

  void _checkAndProceed() {
    if (_parentPreferredSpec != null &&
        _reason != null &&
        _willingnessToComply != null &&
        _financialAbility != null) {
      // تم التعديل: الانتقال لصفحة الدرجات الأكاديمية
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const AcademicGradesScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("يرجى تعبئة كافة الحقول للمتابعة"),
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
                  const Text("العائلة والظروف الشخصية",
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  _buildDropdown("التخصص الذي يفضله والداك", _specializations,
                      (val) => setState(() => _parentPreferredSpec = val)),
                  _buildDropdown("السبب الرئيسي لتفضيلهم", _complianceReasons,
                      (val) => setState(() => _reason = val)),
                  const SizedBox(height: 20),
                  const Text("هل أنت مستعد لتحقيق رغبة الأهل؟",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  _buildRadioGroup(["نعم", "لا", "ربما"], _willingnessToComply,
                      (val) => setState(() => _willingnessToComply = val)),
                  const SizedBox(height: 20),
                  const Text("القدرة المادية للعائلة",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  _buildRadioGroup(
                      ["محدودة الدخل", "جيدة الدخل"],
                      _financialAbility,
                      (val) => setState(() => _financialAbility = val)),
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
                        onPressed: _checkAndProceed,
                        style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1E438D)),
                        child: const Text("التالي",
                            style: TextStyle(color: Colors.white)))),
              ],
            ),
          ),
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
                (route) => false);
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

  Widget _buildDropdown(
      String label, List<String> items, Function(String?) onChanged) {
    return Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
      Text(label),
      DropdownButtonFormField<String>(
        items: items
            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
            .toList(),
        onChanged: onChanged,
        decoration: const InputDecoration(
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.symmetric(horizontal: 10)),
      ),
      const SizedBox(height: 15),
    ]);
  }

  Widget _buildRadioGroup(
      List<String> options, String? groupValue, Function(String?) onChanged) {
    return Column(
        children: options
            .map((option) => RadioListTile<String>(
                  title: Text(option,
                      textAlign: TextAlign.right), // محاذاة النص لليمين
                  value: option,
                  groupValue: groupValue,
                  onChanged: onChanged,
                  controlAffinity: ListTileControlAffinity
                      .trailing, // نقل الدائرة لجهة اليمين
                ))
            .toList());
  }
}
