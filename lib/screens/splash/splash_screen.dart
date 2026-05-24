import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../onboarding/onboarding_screen.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _slideAnimation;
  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
    // 1. أنيميشن التلاشي والظهور
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );
    // 2. أنيميشن التكبير (تبدأ من 85% من حجمها وتصل لـ 100%)
    _scaleAnimation = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutBack),
    );
    // 3. أنيميشن التحرك (تأتي من الأسفل بمقدار خفيف جداً للأعلى)
    _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.15), end: Offset.zero).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
    );
    _animationController.forward();
    // ملحوظة مبرمج: قمت بإعادة وقت الانتظار إلى 4 ثوانٍ (4000ms) لأن الـ 500ms (نصف ثانية) سريعة جداً وتخطف الشاشة قبل رؤية الأنيميشن
    Future.delayed(const Duration(milliseconds:6000), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (_, __, ___) => const OnboardingScreen(),
            transitionsBuilder: (_, animation, __, child) => FadeTransition(
              opacity: animation,
              child: child,
            ),
            transitionDuration: const Duration(milliseconds: 600),
          ),
        );
      }
    });
  }
  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    const logoOrange = Color(0xFFFF752E);
    const logoOrangeDark = Color(0xFFC45A25);
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              logoOrange,
              logoOrangeDark,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0),
            child: Column(
              children: [
                const Spacer(flex: 2),

                // تطبيق أنيميشن الحركة، التكبير، والظهور التدريجي على الصورة معاً
                Center(
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: ScaleTransition(
                      scale: _scaleAnimation,
                      child: FadeTransition(
                        opacity: _fadeAnimation,
                        child: Transform.translate(
                          offset: const Offset(0, -20),
                          child: Material(
                            elevation: 12,
                            shadowColor: Colors.black26,
                            borderRadius: BorderRadius.circular(28),
                            color: Colors.transparent,
                            child: Container(
                              width: screenSize.width * 0.87, // جعل العرض متجاوباً بدلاً من الرقم الثابت 700 ليعمل على كل الشاشات
                              height: screenSize.height * 0.4,
                              padding: const EdgeInsets.all(16.0),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(28),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.08), // تقليل تباين الظل ليتماشى مع الألوان الهادئة
                                    blurRadius: 24,
                                    offset: const Offset(0, 12),
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: Image.asset(
                                  'images/Spalach.png',
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const Spacer(flex: 4),
                Center(
                  child: SizedBox(
                    width: screenSize.width * 0.6, // يأخذ 40% من عرض الشاشة ليكون أنيقاً ونحيفاً
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10), // حواف دائرية للخط نفسه
                      child: LinearProgressIndicator(
                        backgroundColor: Colors.white.withOpacity(0.2), // أرضية الخط الباهتة
                        color: Colors.white,
                        minHeight:7, // سمك نحيف جداً واحترافي
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}