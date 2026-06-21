// ignore_for_file: file_names, avoid_print, prefer_const_constructors, prefer_const_literals_to_create_immutables
import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'FamilyInfluenceScreen.dart';

class SpecializationScreen extends StatefulWidget {
  const SpecializationScreen({super.key});

  @override
  State<SpecializationScreen> createState() => _SpecializationScreenState();
}

class _SpecializationScreenState extends State<SpecializationScreen> {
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

  String? _firstChoice, _secondChoice, _thirdChoice;
  String? _flexibility;

  void _checkAndProceed() {
    if (_firstChoice != null &&
        _secondChoice != null &&
        _thirdChoice != null &&
        _flexibility != null) {
      // الانتقال للواجهة التالية
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const FamilyInfluenceScreen()),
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
          // جزء المحتوى القابل للتمرير
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text("تحديد التخصصات الجامعية",
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const Text("اختر التخصصات التي تثير اهتمامك أكثر",
                      style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 20),
                  _buildDropdown("الخيار الأول (الأكثر تفضيلاً)", _firstChoice,
                      (val) => setState(() => _firstChoice = val)),
                  _buildDropdown("الخيار الثاني", _secondChoice,
                      (val) => setState(() => _secondChoice = val)),
                  _buildDropdown("الخيار الثالث", _thirdChoice,
                      (val) => setState(() => _thirdChoice = val)),
                  const SizedBox(height: 30),
                  const Text("المرونة في الاختيار",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  _buildRadioOption("نعم",
                      "أنا منفتح تماماً لاقتراحات النظام المبنية على مهاراتي."),
                  _buildRadioOption("إلى حد ما",
                      "قد أفكر في الأمر بناءً على قوة الحجج والنتائج."),
                  _buildRadioOption("لا",
                      "أنا متمسك بخياري الأول بغض النظر عن النتائج الأخرى."),
                ],
              ),
            ),
          ),
          // منطقة الأزرار ثابتة في الأسفل
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)]),
            child: _buildActionButtons(),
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

  Widget _buildDropdown(
      String label, String? value, Function(String?) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(label),
        DropdownButtonFormField<String>(
          value: value,
          hint: const Text("اختر التخصص..."),
          items: _specializations
              .map((spec) => DropdownMenuItem(value: spec, child: Text(spec)))
              .toList(),
          onChanged: onChanged,
          decoration: const InputDecoration(
              border: OutlineInputBorder(),
              contentPadding: EdgeInsets.symmetric(horizontal: 10)),
        ),
        const SizedBox(height: 15),
      ],
    );
  }

  Widget _buildRadioOption(String title, String subtitle) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: RadioListTile<String>(
        // جعل النص يبدأ من اليمين
        title: Text(
          title,
          style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14), // تم تصغير الخط قليلاً
          textAlign: TextAlign.right,
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(fontSize: 12), // تم تصغير الخط ليكون مناسباً
          textAlign: TextAlign.right,
        ),
        value: title,
        groupValue: _flexibility,
        onChanged: (val) => setState(() => _flexibility = val),
        // نقل الدائرة لليمين لجعل التنسيق متوافقاً مع اليمين
        controlAffinity: ListTileControlAffinity.trailing,
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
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
            child: const Text("التالي", style: TextStyle(color: Colors.white)),
          ),
        ),
      ],
    );
  }
}
