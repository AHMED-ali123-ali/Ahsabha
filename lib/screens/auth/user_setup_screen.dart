import 'package:ehsabha/screens/otp/otp.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math';
class UserSetupScreen extends StatefulWidget {
  const UserSetupScreen({super.key});

  @override
  State<UserSetupScreen> createState() => _UserSetupScreenState();
}

class _UserSetupScreenState extends State<UserSetupScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _phoneController = TextEditingController(); // وحدة التحكم لحقل رقم الهاتف
  final _meterController = TextEditingController();

  // متغيرات لمتابعة حالة رفع الصور
  bool _isIdCardUploading = false;
  bool _isIdCardUploaded = false;

  bool _isMeterUploading = false;
  bool _isMeterUploaded = false;

  // لتتبع ما إذا كان المستخدم حاول إرسال الفورم
  bool _showImageError = false;

  // الألوان المعتمدة للهوية الخاصة بك
  static const Color brandOrange = Color(0xFFEF7448);
  static const Color brandOrangeLight = Color(0xFFFFEFE9);
  static const Color darkBlueText = Color(0xFF2D3748);
  static const Color bgGray = Color(0xFFF8FAFC);

  // تحديث شرط الحساب ليشمل الهاتف 11 رقم والعداد 7 أرقام
  bool get _isAllDataComplete {
    final bool isNameFieldsValid = _nameController.text.trim().isNotEmpty &&
        _nameController.text.trim().split(' ').length >= 3;

    // التأكد من أن رقم الهاتف يتكون من 11 رقماً بالضبط
    final bool isPhoneValid = _phoneController.text.trim().isNotEmpty &&
        _phoneController.text.trim().length == 11;

    // التأكد من أن العداد يتكون من 7 أرقام بالتمام
    final bool isMeterValid = _meterController.text.trim().isNotEmpty &&
        _meterController.text.trim().length == 7;

    final bool isImagesValid = _isIdCardUploaded && _isMeterUploaded;

    return isNameFieldsValid && isPhoneValid && isMeterValid && isImagesValid;
  }

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_updateButtonState);
    _phoneController.addListener(_updateButtonState);
    _meterController.addListener(_updateButtonState);
  }

  @override
  void dispose() {
    _nameController.removeListener(_updateButtonState);
    _phoneController.removeListener(_updateButtonState);
    _meterController.removeListener(_updateButtonState);
    _nameController.dispose();
    _phoneController.dispose();
    _meterController.dispose();
    super.dispose();
  }

  void _updateButtonState() {
    setState(() {});
  }

  void _uploadIdCard() async {
    if (_isIdCardUploading) return;
    setState(() {
      _isIdCardUploading = true;
      _showImageError = false;
    });
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      _isIdCardUploading = false;
      _isIdCardUploaded = true;
    });
  }

  void _uploadMeterCard() async {
    if (_isMeterUploading) return;
    setState(() {
      _isMeterUploading = true;
      _showImageError = false;
    });
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      _isMeterUploading = false;
      _isMeterUploaded = true;
    });
  }

  // دوال لحذف الصور وإعادة الرفع
  void _deleteIdCard() {
    setState(() {
      _isIdCardUploaded = false;
      _isIdCardUploading = false;
    });
  }

  void _deleteMeterCard() {
    setState(() {
      _isMeterUploaded = false;
      _isMeterUploading = false;
    });
  }

  // عناوين جانبية لتنظيم محتوى الصفحة بشكل مريح للعين
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 8, right: 4),
      child: Text(
        title,
        style: const TextStyle(
          fontFamily: 'Cairo',
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    );
  }

  // ويدجت رفع الصور المطور مع ميزة الحذف
  Widget _buildImagePicker({
    required String label,
    required IconData icon,
    required bool isUploading,
    required bool isUploaded,
    required VoidCallback onTap,
    required VoidCallback onDelete, // كول باك لحذف الصورة
    required bool hasError,
    required String errorText,
    required String imagePath,
    required String uploadingText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            GestureDetector(
              onTap: isUploading ? null : (isUploaded ? null : onTap), // منع الضغط إذا تم الرفع بالفعل إلا لو ضغط حذف
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                height: 240,
                decoration: BoxDecoration(
                  color: isUploaded ? Colors.white : const Color(0xFFECEFF3),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: hasError
                        ? Colors.red.shade400
                        : isUploaded
                        ? Colors.green.shade400
                        : isUploading
                        ? brandOrange
                        : Colors.transparent,
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: isUploaded ? Colors.green.withOpacity(0.03) : Colors.black.withOpacity(0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    )
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isUploaded ? Colors.green.shade50 : Colors.grey.shade100,
                              width: 1,
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: isUploaded
                                ? Image.asset(imagePath, fit: BoxFit.cover)
                                : Center(
                              child: Container(
                                width: 66,
                                height: 66,
                                alignment: Alignment.center,
                                child: Icon(
                                  icon,
                                  color: isUploading ? brandOrange : Colors.grey.shade500,
                                  size: 55,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        label,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: darkBlueText,
                        ),
                      ),
                      const SizedBox(height: 4),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        child: isUploading
                            ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          textDirection: TextDirection.ltr,
                          children: [
                            const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(brandOrange),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              uploadingText,
                              style: const TextStyle(
                                fontFamily: 'Cairo',
                                color: brandOrange,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        )
                            : isUploaded
                            ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.check_circle_rounded, color: Colors.green.shade600, size: 26),
                            const SizedBox(width: 4),
                            const Text(
                              'تم الرفع بنجاح',
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                                fontSize: 17,
                              ),
                            ),
                          ],
                        )
                            : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.arrow_upward_rounded, color: Colors.deepOrangeAccent, size: 20),
                            const SizedBox(width: 4),
                            const Text(
                              'اضغط للرفع',
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                color: Colors.deepOrangeAccent,
                                fontWeight: FontWeight.w600,
                                fontSize: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // أيقونة حذف الصورة العائمة
            if (isUploaded)
              Positioned(
                top: 8,
                left: 8,
                child: GestureDetector(
                  onTap: onDelete,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50.withOpacity(0.9),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.red.shade300, width: 1),
                    ),
                    child: Icon(
                      Icons.delete_forever_rounded,
                      color: Colors.red.shade700,
                      size: 30,
                    ),
                  ),
                ),
              ),
          ],
        ),
        if (hasError)
          Padding(
            padding: const EdgeInsets.only(right: 12, top: 4, bottom: 4),
            child: Text(
              errorText,
              style: TextStyle(
                fontFamily: 'Cairo',
                color: Colors.red.shade700,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),
      ],
    );
  }

  // حقول نصية مطورة
  Widget _buildCustomTextField({
    required BoxConstraints constraints,
    required TextEditingController controller,
    required String labelText,
    required IconData prefixIcon,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter>? inputFormatters,
    TextInputAction textInputAction = TextInputAction.next,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.018),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          colorScheme: ColorScheme.light(
            primary: Colors.grey.shade600,
            secondary: Colors.grey.shade600,
          ),
          textSelectionTheme: TextSelectionThemeData(
            cursorColor: Colors.black,
            selectionColor: Colors.grey.shade300,
            selectionHandleColor: Colors.grey.shade600,
          ),
        ),
        child: TextFormField(
          controller: controller,
          cursorColor: Colors.grey.shade700,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          inputFormatters: inputFormatters,
          style: const TextStyle(fontFamily: 'Cairo', fontSize: 19, fontWeight: FontWeight.bold, color: Colors.black),
          decoration: InputDecoration(
            hintText: labelText,
            hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 21, fontWeight: FontWeight.w600),
            labelText: labelText,
            labelStyle: TextStyle(fontFamily: 'Cairo', color: Colors.grey.shade800, fontWeight: FontWeight.bold, fontSize: 21),
            floatingLabelStyle: const TextStyle(
              fontFamily: 'Cairo',
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
            filled: true,
            fillColor: Colors.white,
            prefixIcon: Icon(prefixIcon, color: Colors.grey.shade600, size: 31),
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: const BorderSide(color: Colors.grey, width: 1.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(color: Colors.grey.shade500, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(color: Colors.red.shade300, width: 1.5),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(color: Colors.red.shade500, width: 2),
            ),
            errorStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 12),
          ),
          validator: validator,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isFormReadyToConfirm = _isAllDataComplete;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: brandOrange,
        elevation: 2,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        systemOverlayStyle: SystemUiOverlayStyle.light,
        title: const Text(
          'إعداد الحساب',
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
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                child: Form(
                  key: _formKey,
                  child: Directionality(
                    textDirection: TextDirection.rtl,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Center(
                          child: Container(
                            margin: const EdgeInsets.only(top: 20, bottom: 10),
                            width: MediaQuery.of(context).size.width * 0.85,
                            height: MediaQuery.of(context).size.height * 0.38,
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
                        const SizedBox(height: 16),
                        const Text(
                          'تفعيل الحساب الجديد',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: darkBlueText,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'من فضلك أكمل البيانات والمستندات المطلوبة لتفعيل حسابك',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 15),

                        // قسم البيانات الشخصية
                        _buildSectionHeader('البيانات الشخصية'),
                        _buildCustomTextField(
                          constraints: constraints,
                          controller: _nameController,
                          labelText: 'اكتب اسمك (ثلاثي)',
                          prefixIcon: Icons.person_outline_rounded,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'يرجى إدخال الاسم لتفعيل الحساب';
                            }
                            if (value.trim().split(' ').length < 3) {
                              return 'يرجى إدخال الاسم ثلاثي على الأقل';
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 10),

                        // حقل رقم الهاتف المطور والمضاف حديثاً بنفس التنسيق
                        _buildCustomTextField(
                          constraints: constraints,
                          controller: _phoneController,
                          labelText: '  ادخل رقم الهاتف ',
                          prefixIcon: Icons.phone_android_rounded,
                          keyboardType: TextInputType.phone,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(11), // يمنع كتابة أكثر من 11 رقم
                          ],
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'يرجى إدخال رقم الهاتف';
                            }
                            if (value.trim().length != 11) {
                              return 'رقم الهاتف غير صحيح';
                            }
                            return null;
                          },
                        ),

                        // قسم المستندات المرفوعة
                        _buildSectionHeader('المستندات المطلوبة'),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: _buildImagePicker(
                                label: 'صورة البطاقة الشخصية',
                                icon: Icons.badge_outlined,
                                isUploading: _isIdCardUploading,
                                isUploaded: _isIdCardUploaded,
                                onTap: _uploadIdCard,
                                onDelete: _deleteIdCard, // تمرير دالة الحذف
                                hasError: _showImageError && !_isIdCardUploaded,
                                errorText: 'يرجى رفع صورة البطاقة',
                                imagePath: 'images/img_9.png',
                                uploadingText: 'جاري الرفع',
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: _buildImagePicker(
                                label: 'صورة عداد الكهرباء',
                                icon: Icons.electric_meter_outlined,
                                isUploading: _isMeterUploading,
                                isUploaded: _isMeterUploaded,
                                onTap: _uploadMeterCard,
                                onDelete: _deleteMeterCard, // تمرير دالة الحذف
                                hasError: _showImageError && !_isMeterUploaded,
                                errorText: 'يرجى رفع صورة العداد',
                                imagePath: 'images/img_8.png',
                                uploadingText: 'جاري الرفع',
                              ),
                            ),
                          ],
                        ),

                        // قسم بيانات العداد
                        _buildSectionHeader('بيانات عداد الكهرباء'),

                        _buildCustomTextField(
                          constraints: constraints,
                          controller: _meterController,
                          labelText: 'رقم العداد ( ٧ ارقام )',
                          prefixIcon: Icons.pin_rounded,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.done,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(7), // يمنع إدخال أكثر من 7 أرقام
                          ],
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'يرجى إدخال رقم العداد بشكل صحيح';
                            }
                            if (value.trim().length != 7) {
                              return 'رقم العداد يجب أن يتكون من 7 أرقام بالضبط';
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 35),

                        // زر التأكيد المطور والمنسق بالكامل بلون الهوية الخاص بك
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          height: 59,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: isFormReadyToConfirm ? brandOrange : Colors.grey.shade200,
                          ),
                          child: ElevatedButton(
                            onPressed: () {
                              final valid = _formKey.currentState!.validate();
                              // تأكيد إضافي شامل للشروط قبل الانتقال
                              if (!valid ||
                                  !_isIdCardUploaded ||
                                  !_isMeterUploaded ||
                                  _meterController.text.trim().length != 7 ||
                                  _phoneController.text.trim().length != 11) {
                                setState(() => _showImageError = true);
                              } else {
                                // 💡 التعديل هنا: تمرير رقم الهاتف المدخل تلقائياً إلى صفحة الـ Otp
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => Otp(phoneNumber: _phoneController.text.trim()),
                                  ),
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              foregroundColor: Colors.white,
                              disabledBackgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            ),
                            child: Row(
                              textDirection: TextDirection.rtl,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Transform.rotate(
                                  angle: pi,
                                  child: const Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    size: 25,
                                  ),
                                ),
                                const SizedBox(width:5),
                                Text(
                                  'تأكيد الحساب',
                                  style: TextStyle(
                                    fontFamily: 'Cairo',
                                    fontWeight: FontWeight.bold,
                                    fontSize: 26,
                                    color: isFormReadyToConfirm ? Colors.white : Colors.grey.shade400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 25),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}