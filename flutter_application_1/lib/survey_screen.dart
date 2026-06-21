import 'package:flutter/material.dart';
import 'InterestsScreen.dart';
import 'home_screen.dart'; // تأكدي من استيراد ملف الهوم

class SurveyScreen extends StatefulWidget {
  const SurveyScreen({super.key});

  @override
  State<SurveyScreen> createState() => _SurveyScreenState();
}

class _SurveyScreenState extends State<SurveyScreen> {
  // متغيرات لتخزين القيم المختارة
  String? _selectedAge;
  String? _selectedGender;
  String? _selectedBranch;
  String? _selectedCity;

  // القوائم المنسدلة
  final List<String> _ages =
      List.generate(3, (index) => (17 + index).toString());
  final List<String> _genders = ["ذكر", "أنثى"];
  final List<String> _branches = ["علمي", "أدبي", "تجاري", "مهني", "صناعي"];
  final List<String> _cities = [
    "دمشق",
    "ريف دمشق",
    "حمص",
    "حماة",
    "اللاذقية",
    "طرطوس",
    "حلب",
    "إدلب",
    "درعا",
    "السويداء",
    "دير الزور",
    "الحسكة",
    "الرقة",
    "أخرى"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Academic Compass"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Container(
              height: 160,
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Icon(Icons.image, size: 50, color: Colors.blue),
            ),
            const Text(
              "ابدأ رحلتك الأكاديمية بثقة",
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E438D)),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            const Text(
              "يرجى تقديم معلوماتك الأساسية لمساعدتنا في تخصيص توصياتك التعليمية والمهنية.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: Colors.grey, height: 1.4),
            ),
            const SizedBox(height: 25),
            _buildDropdown("العمر", Icons.calendar_today, _ages,
                (val) => setState(() => _selectedAge = val)),
            _buildDropdown("الجنس", Icons.person_outline, _genders,
                (val) => setState(() => _selectedGender = val)),
            _buildDropdown("الفرع الدراسي", Icons.school_outlined, _branches,
                (val) => setState(() => _selectedBranch = val)),
            _buildDropdown("المدينة / المحافظة", Icons.location_on_outlined,
                _cities, (val) => setState(() => _selectedCity = val)),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 45,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E438D),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10))),
                onPressed: () {
                  if (_selectedAge != null &&
                      _selectedGender != null &&
                      _selectedBranch != null &&
                      _selectedCity != null) {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const InterestsScreen()));
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                        content: Text("يرجى تعبئة جميع الحقول")));
                  }
                },
                child: const Text("التالي →",
                    style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1, // بما أن هذه صفحة فرعية، نترك التبويب فعالاً
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 2) {
            // الخروج
            Navigator.pop(context);
          } else {
            // الانتقال إلى HomeScreen مع تحديد التبويب المطلوب (0 للبروفايل، 1 للرئيسية)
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

  Widget _buildDropdown(String label, IconData icon, List<String> items,
      Function(String?) onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<String>(
        isDense: true,
        decoration: InputDecoration(
          labelText: label,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          prefixIcon: Icon(icon, size: 20),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
        items: items.map((String item) {
          return DropdownMenuItem<String>(
              value: item,
              child: Text(item, style: const TextStyle(fontSize: 14)));
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }
}
