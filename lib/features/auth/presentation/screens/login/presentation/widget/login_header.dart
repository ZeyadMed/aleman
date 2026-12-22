import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/theme/app_colors.dart';
import '../../../../../../../core/theme/app_text_theme.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        22.w,
        MediaQuery.of(context).padding.top + 32.h,
        22.w,
        30.h,
      ),
      decoration: const BoxDecoration(gradient: AppColors.mainGradient),
      child: Stack(
        children: [
          Positioned(
            top: -40.h,
            right: -40.w,
            child: Container(
              width: 140.w,
              height: 140.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.07),
                  width: 30,
                ),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 54.w,
                height: 54.h,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(14.r),
                ),
                child: Icon(
                  Icons.business_rounded,
                  color: Colors.white,
                  size: 28.sp,
                ),
              ),
              SizedBox(height: 14.h),
              Text(
                'auth.title'.tr(),
                style: AppTextTheme.h1.copyWith(color: Colors.white),
              ),
              SizedBox(height: 4.h),
              Text(
                'auth.subtitle'.tr(),
                style: AppTextTheme.bodySmall.copyWith(color: Colors.white70),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
