import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';

class HomeAppBar extends StatelessWidget {
  final VoidCallback onMenuTap;
  final VoidCallback onNotificationTap;

  const HomeAppBar({
    super.key,
    required this.onMenuTap,
    required this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 70.h,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        child: Row(
          children: [
            IconButton(
              onPressed: onMenuTap,
              icon: Icon(
                Icons.menu,
                size: 28.sp,
                color: AppColors.primary,
              ),
            ),

            Expanded(
              child: Center(
                child: Text(
                  "PetNest",
                  style: AppTextStyles.title.copyWith(
                    fontSize: 30.sp,
                  ),
                ),
              ),
            ),

            IconButton(
              onPressed: onNotificationTap,
              icon: Icon(
                Icons.notifications_none,
                size: 28.sp,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}