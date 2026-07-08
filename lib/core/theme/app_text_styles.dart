import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app_colors.dart';

class AppTextStyles {
  // ======================
  // BASE STYLES
  // ======================

  static TextStyle get title => TextStyle(
    fontSize: 32.sp,
    fontWeight: FontWeight.w800,
    color: AppColors.primary,
  );

  static TextStyle get subtitle => TextStyle(
    fontSize: 15.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.onSurfaceVariant,
  );

  static TextStyle get label => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.onBackground,
  );

  static TextStyle get hint => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.onSurfaceVariant.withValues(alpha: 0.6),
  );

  static TextStyle get button => TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeight.w700,
    color: AppColors.onPrimary,
  );

  static TextStyle get footer => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.onSurfaceVariant,
  );

  static TextStyle get link => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w700,
    color: AppColors.primary,
  );

  // ======================
  // ALIASES
  // ======================

  static TextStyle get appTitle => title;
  static TextStyle get authSubtitle => subtitle;
  static TextStyle get fieldLabel => label;
  static TextStyle get buttonText => button;
  static TextStyle get footerText => footer;
  static TextStyle get footerLink => link;
  static TextStyle get body => subtitle;
  static TextStyle get headline => title;
}
