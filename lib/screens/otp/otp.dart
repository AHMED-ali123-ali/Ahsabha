import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../widgets/main_navigation.dart';
import '../auth/user_setup_screen.dart';

class Otp extends StatefulWidget {
  final String phoneNumber; // برامتر استقبال رقم الهاتف الممرر من الصفحة السابقة

  const Otp({super.key, required this.phoneNumber});

  @override
  State<Otp> createState() => _OtpState();
}

class _OtpState extends State<Otp> {
  // خانات التحكم في النصوص لكل رقم من الستة
  final List<TextEditingController> _controllers = List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  // إعدادات العداد التنازلي لإعادة إرسال الكود
  Timer? _timer;
  int _startSeconds = 60;
  bool _canResend = false;

  // الألوان المعتمدة للهوية الخاصة بك
  static const Color brandOrange = Color(0xFFEF7448);
  static const Color darkBlueText = Color(0xFF2D3748);

  @override
  void initState() {
    super.initState();
    _startTimer();
    // إضافة مستمعين لتحديث حالة الزر عند الكتابة
    for (var controller in _controllers) {
      controller.addListener(_updateButtonState);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (var i = 0; i < 6; i++) {
      _controllers[i].removeListener(_updateButtonState);
      _controllers[i].dispose();
      _focusNodes[i].dispose();
    }
    super.dispose();
  }

  void _updateButtonState() {
    setState(() {});
  }

  // تشغيل הعداد التنازلي
  void _startTimer() {
    setState(() {
      _startSeconds = 60;
      _canResend = false;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_startSeconds == 0) {
        setState(() {
          _timer?.cancel();
          _canResend = true;
        });
      } else {
        setState(() {
          _startSeconds--;
        });
      }
    });
  }

  // تجميع الـ OTP المدخل كـ String واحد مكون من 6 أرقام
  String get _enteredOtp {
    return _controllers.map((controller) => controller.text).join();
  }

  // 💡 دالة التحقق المحدثة: الزر لن يفتح إلا إذا تم إدخال الكود (147928) بالتحديد وبنفس الترتيب
  bool get _isOtpComplete {
    bool allFilled = _controllers.every((controller) => controller.text.isNotEmpty);
    return allFilled && _enteredOtp == "147928";
  }

  // إعادة إرسال الكود
  void _resendCode() {
    if (!_canResend) return;
    _startTimer();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // الـ AppBar البرتقالي المطور
      appBar: AppBar(
        backgroundColor: brandOrange,
        elevation: 2,
        centerTitle: true,
        automaticallyImplyLeading: false, // إلغاء السهم الافتراضي للتحكم الكامل

        // نقل زر العودة ليكون في ناحية الشمال (اليسار) عند الـ RTL
        leading: Center(
          child: Padding(
            padding: const EdgeInsets.only(left: 7), // تنسيق المسافة من جهة الشمال
            child: GestureDetector(
              onTap: () {
                // الانتقال الصريح لصفحة إعداد الحساب UserSetupScreen عند الضغط
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const UserSetupScreen()),
                );
              },
              child: Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.arrow_back_ios_new_rounded, // أيقونة عودة متجهة جهة اليسار
                  color: Colors.black,
                  size: 22,
                ),
              ),
            ),
          ),
        ),
        title: const Text(
          'تأكيد الحساب',
          style: TextStyle(
            fontFamily: 'Cairo',
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
      ),
      body: SafeArea(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 30),

                  // حاوية الصورة الثابتة للهوية البصرية لـ Ahsebha
                  Center(
                    child: Container(
                      margin: const EdgeInsets.only(top: 20, bottom: 10),
                      width: MediaQuery.of(context).size.width * 0.83,
                      height: MediaQuery.of(context).size.height * 0.33,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(
                          color: brandOrange,
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.09),
                            blurRadius: 20,
                            offset: const Offset(0, 12),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(22),
                        child: Image.asset(
                          'images/Spalach.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    ' ادخل رمز التحقق',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      color: darkBlueText,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // نص الشرح مع إظهار رقم الموبايل باللون البرتقالي
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                      children: [
                        const TextSpan(text: 'لقد أرسلنا رمز التحقق المكون من 6 أرقام إلى رقم الهاتف  '),
                        TextSpan(
                          text: widget.phoneNumber, // الرقم الممرر ديناميكياً
                          style: const TextStyle(
                            color: Color(0xFFEF7448),
                            fontWeight: FontWeight.w800,
                            fontSize: 23,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 35),

                  // خانات إدخال الـ OTP الستة مع حواف برتقالية مطورة
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    textDirection: TextDirection.ltr, // تبدأ الكتابة من اليسار إلى اليمين
                    children: List.generate(6, (index) {
                      return SizedBox(
                        width: MediaQuery.of(context).size.width * 0.125,
                        height: 65,
                        child: TextFormField(
                          controller: _controllers[index],
                          focusNode: _focusNodes[index],
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(1),
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          decoration: InputDecoration(
                            counterText: '',
                            filled: true,
                            fillColor: const Color(0xFFF8FAFC),
                            contentPadding: EdgeInsets.zero,
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide(color: Colors.black.withOpacity(0.6)),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: const BorderSide(color: brandOrange, width: 2.5),
                            ),
                          ),
                          onChanged: (value) {
                            if (value.isNotEmpty) {
                              if (index < 5) {
                                _focusNodes[index + 1].requestFocus();
                              } else {
                                _focusNodes[index].unfocus();
                              }
                            } else {
                              if (index > 0) {
                                _focusNodes[index - 1].requestFocus();
                              }
                            }
                          },
                        ),
                      );
                    }),
                  ),

                  const SizedBox(height: 35),

                  // العداد الزمني وزر إعادة إرسال الكود المنسق داخل بوكس
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _canResend ? 'لم يصلك الكود؟ ' : 'جاري الارسال :  ',
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      GestureDetector(
                        onTap: _canResend ? _resendCode : null,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                          decoration: BoxDecoration(
                            color: _canResend ? brandOrange : Colors.grey.shade700,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Text(
                            _canResend
                                ? 'إعادة الارسال '
                                : '00:${_startSeconds.toString().padLeft(2, '0')}',
                            style: const TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 45),

                  // زر تأكيد الرمز المطور والتفاعلي حسب صحة الكود المدخل
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    height: 59,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: _isOtpComplete ? brandOrange : Colors.grey.shade200,
                    ),
                    child: ElevatedButton(
                      onPressed: _isOtpComplete
                          ? () {
                        debugPrint("Entered OTP: $_enteredOtp");

                        // الانتقال للرئيسية وحذف تاريخ التنقل الخلفي
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (_) => const MainNavigation()),
                              (route) => false,
                        );
                      }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        foregroundColor: Colors.white,
                        disabledBackgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      ),
                      child: Text(
                        'تحقق ومتابعة',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.bold,
                          fontSize: 26,
                          color: _isOtpComplete ? Colors.white : Colors.grey.shade400,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}