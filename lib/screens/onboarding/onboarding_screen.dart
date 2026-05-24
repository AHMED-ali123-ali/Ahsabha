import 'package:flutter/material.dart';
import '../auth/user_setup_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // اللون البرتقالي الموحد للتطبيق كـ Brand identity
  static const Color brandOrange = Color(0xFFEF7448);

  // Matrix بالصياغة المصرية الاحترافية لبراند "احسبها"
  final List<Map<String, dynamic>> _pages = [
    {
      'title': 'افهم استهلاك الكهرباء بسهولة',
      'description': 'أول تطبيق في مصر بيفهم ويحلل استهلاكك للكهرباء تحت إشراف وزارة الكهرباء والطاقة المتجددة',
      'image': 'images/img_1.png',
    },
    {
      'title': 'توقع فاتورتك قبل صدورها',
      'description': 'استخدم تطبيق "احسبها" لمعرفة التكلفة المتوقعة لاستهلاكك بدقة ورتّب ميزانيتك قبل ما الفاتورة تفاجئك',
      'image': 'images/img_7.png',
    },
    {
      'title': 'رَشّد استهلاكك ووفر في فلوسك',
      'description': 'اكتشف الأجهزة الأكثر سحبًا للطاقة في بيتك واحصل على نصائح ذكية ومخصصة تساعدك تقلل استهلاكك',
      'image': 'images/img_6.png',
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isLastPage = _currentPage == _pages.length - 1;
    final double maxButtonWidth = MediaQuery.of(context).size.width - 48;

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SafeArea(
        child: Column(
          children: [
            // 🌟 الهيدر العلوي: يحتوي على زر رجوع (يسار) وزر تخطي (يمين) بنفس التنسيق تماماً
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween, // يوزع الأزرار أقصى اليمين وأقصى اليسار
                children: [
                  // 🌟 زرار "رجوع" فوق على الشمال (يظهر فقط في الصفحة الأخيرة)
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 250),
                    opacity: isLastPage ? 1.0 : 0.0,
                    child: IgnorePointer(
                      ignoring: !isLastPage,
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFFEF7448),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: TextButton(
                          onPressed: () {
                            _pageController.previousPage(
                              duration: const Duration(milliseconds: 500),
                              curve: Curves.easeOutQuint,
                            );
                          },
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: const Text(
                            'رجوع',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 22,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  // زرار "تخطي" فوق على اليمين (يختفي في الصفحة الأخيرة)
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 250),
                    opacity: isLastPage ? 0.0 : 1.0,
                    child: IgnorePointer(
                      ignoring: isLastPage,
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFFEF7448),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: TextButton(
                          onPressed: () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(builder: (_) => const UserSetupScreen()),
                            );
                          },
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: const Text(
                            'تخطي',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 22,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // محتوى الصفحات المتنقلة
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  final String title = _pages[index]['title'] as String;
                  final String description = _pages[index]['description'] as String;
                  final String imagePath = _pages[index]['image'] as String;

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // كارت الصورة بالـ Shadow الأسود البارز والقوي
                        Container(
                          height: MediaQuery.of(context).size.height * 0.35,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(28),
                            border: Border.all(
                              color: Colors.black.withOpacity(0.12),
                              width: 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.22),
                                blurRadius: 20,
                                spreadRadius: 2,
                                offset: const Offset(0, 0),
                              ),
                            ],
                          ),
                          clipBehavior: Clip.antiAlias,
                          padding: const EdgeInsets.all(12),
                          child: Image.asset(
                            imagePath,
                            fit: BoxFit.fill,
                            errorBuilder: (context, error, stackTrace) {
                              return Center(
                                child: Icon(
                                  Icons.image_outlined,
                                  size: 90,
                                  color: brandOrange.withOpacity(0.3),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 28),

                        // العنوان
                        Text(
                          title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 26,
                            fontWeight: FontWeight.w900,
                            color: Colors.black,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 16),

                        // كارت الشرح (الوصف فقط)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFFFF),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: const Color(0xFFEF7448),
                              width: 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFEF7448).withOpacity(0.03),
                                blurRadius: 12,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Text(
                            description,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF000000),
                              height: 1.6,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // الجزء السفلي: التحكم والمؤشرات (نقاط التنقل فقط)
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // نقاط المؤشر متمركزة في المنتصف بشكل نظيف ومريح للعين
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _pages.length,
                          (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 8,
                        width: _currentPage == index ? 28 : 8,
                        decoration: BoxDecoration(
                          color: _currentPage == index
                              ? brandOrange
                              : brandOrange.withOpacity(0.25),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),

                  // زر التفاعل المتمدد والآمن من الـ Overflow
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: isLastPage ? maxButtonWidth : 180.0,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        if (isLastPage) {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(builder: (_) => const UserSetupScreen()),
                          );
                        } else {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 500),
                            curve: Curves.easeOutQuint,
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: brandOrange,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        child: Row(
                          key: ValueKey<int>(_currentPage),
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Text(
                                isLastPage ? 'تسجيل الدخول' : 'التالي',
                                style: const TextStyle(
                                  fontFamily: 'Cairo',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 26,
                                  letterSpacing: 0.5,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(
                              Icons.arrow_forward_rounded,
                              size: 25,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}