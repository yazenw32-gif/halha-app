import 'package:flutter/material.dart';
import 'dart:ui';

void main() {
  runApp(const HalhaApp());
}

class HalhaApp extends StatelessWidget {
  const HalhaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'حلها',
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar', 'IQ'),
      theme: ThemeData(
        fontFamily: 'Cairo', // تأكد من إضافة خط Cairo أو IBM Plex Sans Arabic في pubspec.yaml
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5B2FD1),
          primary: const Color(0xFF5B2FD1),
          surface: const Color(0xFFF4F1FA),
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // صفحات التطبيق
  final List<Widget> _pages = [
    const HomeScreen(),
    const Center(child: Text('صفحة القبولات', style: TextStyle(fontSize: 24))),
    const Center(child: Text('المؤقت الذكي', style: TextStyle(fontSize: 24))),
    const Center(child: Text('الإعدادات', style: TextStyle(fontSize: 24))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F1FA),
      body: Stack(
        children: [
          // عرض الصفحة الحالية
          IndexedStack(
            index: _selectedIndex,
            children: _pages,
          ),
          
          // ─── شريط التنقل السفلي (الكبسولة المتمددة) ───
          Positioned(
            bottom: 25,
            left: 20,
            right: 20,
            child: Container(
              height: 75,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.85),
                borderRadius: BorderRadius.circular(40),
                border: Border.all(color: const Color(0xFFE4DDF3), width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF37177F).withOpacity(0.12),
                    blurRadius: 24,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(40),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildNavItem(0, Icons.home_rounded, 'الرئيسية'),
                        _buildNavItem(1, Icons.assignment_rounded, 'القبولات'),
                        _buildNavItem(2, Icons.timer_rounded, 'المؤقت'),
                        _buildNavItem(3, Icons.settings_rounded, 'الإعدادات'),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // مكوّن زر التنقل الواحد (ينفتح عند تحديده)
  Widget _buildNavItem(int index, IconData icon, String label) {
    bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          gradient: isSelected
              ? const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF7C55E8), Color(0xFF5B2FD1), Color(0xFF37177F)],
                )
              : null,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: isSelected ? Colors.white.withOpacity(0.2) : Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: isSelected ? Colors.white : const Color(0xFF857A9E),
                size: 22,
              ),
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 350),
              curve: Curves.easeOutCubic,
              axis: Axis.horizontal,
              child: isSelected
                  ? Padding(
                      padding: const EdgeInsets.only(right: 8.0, left: 4.0),
                      child: Text(
                        label,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            )
          ],
        ),
      ),
    );
  }
}

// ─── الصفحة الرئيسية ───
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 60, 24, 120),
      children: [
        
        // ─── رأس الصفحة (الترحيب وأزرار البحث) ───
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                _iconButton(Icons.search_rounded),
                const SizedBox(width: 12),
                _iconButton(Icons.auto_awesome_rounded),
              ],
            ),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('حياك في حلها', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Colors.grey, letterSpacing: 1.5)),
                  Text('صباح الخير، يا بطل؟', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Container(
              width: 50, height: 50,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF5B2FD1), width: 2),
                color: const Color(0xFFE4DDF3), // مكان لصورة المستخدم
              ),
              child: const Icon(Icons.person, color: Color(0xFF5B2FD1)),
            ),
          ],
        ),
        const SizedBox(height: 35),

        // ─── السلايدر (البانر) ───
        Container(
          height: 160,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF4C1D95), Color(0xFF7C3AED)],
              begin: Alignment.topLeft, end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(30),
            boxShadow: [BoxShadow(color: const Color(0xFF4C1D95).withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10))],
          ),
          padding: const EdgeInsets.all(25),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('الدوري البرونزي', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                    SizedBox(height: 4),
                    Text('تنافس مع طلاب بمستواك وانضم للدوري', style: TextStyle(color: Colors.white70, fontSize: 13)),
                  ],
                ),
              ),
              Text('🏆', style: TextStyle(fontSize: 55)),
            ],
          ),
        ),
        const SizedBox(height: 40),

        // ─── الشعار المربع المركزي ───
        Container(
          height: 220,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF7C55E8), Color(0xFF5B2FD1), Color(0xFF37177F)],
              begin: Alignment.topLeft, end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(40),
            boxShadow: [BoxShadow(color: const Color(0xFF37177F).withOpacity(0.4), blurRadius: 25, offset: const Offset(0, 12))],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // استخدم صورة اللوغو هنا Image.asset('assets/logo.png')
              const Text('حلها', style: TextStyle(color: Colors.white, fontSize: 50, fontWeight: FontWeight.w900)),
              const SizedBox(height: 15),
              Container(height: 1, width: 60, color: Colors.white.withOpacity(0.5)),
              const SizedBox(height: 15),
              const Text('رفيقك بالتعليم المهني', style: TextStyle(color: Colors.white70, letterSpacing: 2, fontSize: 12, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        const SizedBox(height: 35),

        // ─── زر النتائج ───
        _actionButton('نتائج السادس الإعدادي', const Color(0xFF5B2FD1)),
        const SizedBox(height: 45),

        // ─── الأقسام المهنية (البطاقات الملونة) ───
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('الأقسام المهنية', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            TextButton(
              onPressed: () {},
              child: const Text('عرض الكل', style: TextStyle(color: Color(0xFF5B2FD1), fontWeight: FontWeight.bold)),
            )
          ],
        ),
        const SizedBox(height: 15),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.9,
          children: [
            _branchCard('الفرع التطبيقي', '📐', const Color(0xFFF87171)),
            _branchCard('تقنية المعلومات', '💻', const Color(0xFF4ADE80)),
            _branchCard('الفرع الصناعي', '🛠️', const Color(0xFFFBBF24)),
            _branchCard('الفرع التجاري', '📈', const Color(0xFF818CF8)),
          ],
        ),
      ],
    );
  }

  Widget _iconButton(IconData icon) {
    return Container(
      width: 45, height: 45,
      decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: const Color(0xFFE4DDF3), width: 1.5)),
      child: Icon(icon, size: 22, color: const Color(0xFF6E6386)),
    );
  }

  Widget _actionButton(String title, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 22),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [color.withOpacity(0.85), color]),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [BoxShadow(color: color.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 8))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
            child: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 16),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text('حصرياً ومباشر', style: TextStyle(color: Colors.white60, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
              Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _branchCard(String name, String emoji, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: color, 
        borderRadius: BorderRadius.circular(35),
      ),
      child: Stack(
        children: [
          // تأثير زجاجي في أسفل البطاقة
          Positioned(
            bottom: 0, left: 0, right: 0, height: 60,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(35)),
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(emoji, style: const TextStyle(fontSize: 45)),
                const SizedBox(height: 15),
                Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
