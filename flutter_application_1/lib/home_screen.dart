import 'package:flutter/material.dart';
import 'survey_screen.dart';

class HomeScreen extends StatefulWidget {
  final String userName;
  final int initialIndex; // إضافة متغير لاستقبال الصفحة المطلوبة

  const HomeScreen({
    super.key,
    required this.userName,
    this.initialIndex = 1, // القيمة الافتراضية هي الرئيسية
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex; // تعيين التبويب عند بدء التشغيل
  }

  Widget _buildProfilePage() {
    return const Center(child: Text("صفحة البروفايل الشخصي"));
  }

  Widget _buildHomePage() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            "مرحباً، ${widget.userName}!",
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            textAlign: TextAlign.right,
          ),
          const SizedBox(height: 10),
          const Text(
            "جاهز لاكتشاف مستقبلك الأكاديمي؟",
            textAlign: TextAlign.right,
          ),
          const SizedBox(height: 30),
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SurveyScreen()),
              );
            },
            child: const Card(
              child: ListTile(
                title: Text("ابدأ الاستبيان", textAlign: TextAlign.right),
                subtitle:
                    Text("لم يتم تحديد تخصصك بعد", textAlign: TextAlign.right),
                leading: Icon(Icons.assignment),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // تحديد القائمة هنا لضمان تحديثها عند الحاجة
    final List<Widget> pages = [
      _buildProfilePage(),
      _buildHomePage(),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Academic Compass"), centerTitle: true),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 2) {
            // خروج: العودة لشاشة تسجيل الدخول
            Navigator.pop(context);
          } else {
            setState(() => _selectedIndex = index);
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
}
