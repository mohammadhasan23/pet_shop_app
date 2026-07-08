import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

import '../../../user/home/presentation/pages/main_layout_page.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../widgets/auth_primary_button.dart';
import '../widgets/auth_text_field.dart';
import 'login_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _cityController = TextEditingController();
  final _districtController = TextEditingController();
  final _googleMapLinkController = TextEditingController();

  bool _obscurePassword = true;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _cityController.dispose();
    _districtController.dispose();
    _googleMapLinkController.dispose();
    super.dispose();
  }

  void _submitRegister() {
    final fullName = _fullNameController.text.trim();
    final email = _emailController.text.trim();
    final phone = _phoneController.text.trim();
    final password = _passwordController.text.trim();
    final city = _cityController.text.trim();
    final district = _districtController.text.trim();
    final googleMapLink = _googleMapLinkController.text.trim();

    if (fullName.isEmpty ||
        email.isEmpty ||
        phone.isEmpty ||
        password.isEmpty ||
        city.isEmpty ||
        district.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('يرجى تعبئة جميع الحقول المطلوبة'),
        ),
      );
      return;
    }

    context.read<AuthBloc>().add(
      RegisterEvent(
        fullName: fullName,
        email: email,
        phoneNumber: phone,
        password: password,
        city: city,
        district: district,
        googleMapLink: googleMapLink.isEmpty ? null : googleMapLink,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }

        if (state is AuthSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('تم إنشاء الحساب بنجاح')),
          );

          // التعديل هنا: التوجيه فوراً للـ MainLayoutPage عند التسجيل الناجح
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (_) => const MainLayoutPage(),
            ),
                (route) => false,
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.screenPadding.w,
              vertical: 20.h,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 520.w),
                child: Container(
                  padding: EdgeInsets.all(24.w),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                    border: Border.all(color: AppColors.surfaceContainerHigh),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryContainer.withOpacity(0.12),
                        blurRadius: 24,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      SizedBox(height: 8.h),

                      /// Title
                      Center(
                        child: Column(
                          children: [
                            Text(
                              'إنشاء حساب جديد',
                              style: AppTextStyles.headline.copyWith(
                                color: AppColors.primary,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              'ابدأ رحلتك معنا اليوم',
                              style: AppTextStyles.body.copyWith(
                                color: AppColors.onSurfaceVariant,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 28.h),

                      /// Full Name
                      AuthTextField(
                        label: 'الاسم الكامل',
                        hint: 'أدخل اسمك بالكامل',
                        icon: Icons.person_outline,
                        controller: _fullNameController,
                        textDirection: TextDirection.rtl,
                      ),

                      SizedBox(height: AppSpacing.md.h),

                      /// Email
                      AuthTextField(
                        label: 'البريد الإلكتروني',
                        hint: 'example@domain.com',
                        icon: Icons.mail_outline,
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        textDirection: TextDirection.ltr,
                      ),

                      SizedBox(height: AppSpacing.md.h),

                      /// Phone
                      AuthTextField(
                        label: 'رقم الجوال',
                        hint: '05XXXXXXXX',
                        icon: Icons.phone_iphone_outlined,
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        textDirection: TextDirection.ltr,
                      ),

                      SizedBox(height: AppSpacing.md.h),

                      /// Password
                      AuthTextField(
                        label: 'كلمة المرور',
                        hint: '••••••••',
                        icon: Icons.lock_outline,
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        textDirection: TextDirection.ltr,
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ),

                      SizedBox(height: AppSpacing.md.h),

                      /// City
                      AuthTextField(
                        label: 'المدينة',
                        hint: 'مثلاً: عمان',
                        icon: Icons.location_on_outlined,
                        controller: _cityController,
                        textDirection: TextDirection.rtl,
                      ),

                      SizedBox(height: AppSpacing.md.h),

                      /// District
                      AuthTextField(
                        label: 'الحي',
                        hint: 'اسم الحي',
                        icon: Icons.home_outlined,
                        controller: _districtController,
                        textDirection: TextDirection.rtl,
                      ),

                      SizedBox(height: AppSpacing.md.h),

                      /// Google Map Link
                      AuthTextField(
                        label: 'رابط الموقع (خرائط جوجل)',
                        hint: 'انسخ رابط موقعك هنا',
                        icon: Icons.map_outlined,
                        controller: _googleMapLinkController,
                        keyboardType: TextInputType.url,
                        textDirection: TextDirection.ltr,
                      ),

                      SizedBox(height: 28.h),

                      BlocBuilder<AuthBloc, AuthState>(
                        builder: (context, state) {
                          final isLoading = state is AuthLoading;

                          return AuthPrimaryButton(
                            text: isLoading ? 'جاري إنشاء الحساب...' : 'إنشاء حساب',
                            onPressed: isLoading ? null : _submitRegister,
                          );
                        },
                      ),

                      SizedBox(height: 20.h),

                      Center(
                        child: Wrap(
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              'لديك حساب بالفعل؟ ',
                              style: AppTextStyles.body.copyWith(
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const LoginPage(),
                                  ),
                                );
                              },
                              child: Text(
                                'تسجيل الدخول',
                                style: AppTextStyles.body.copyWith(
                                  color: AppColors.secondary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 8.h),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}