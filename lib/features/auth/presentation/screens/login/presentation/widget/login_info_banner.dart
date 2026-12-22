import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/theme/app_colors.dart';
import '../../../../../../../core/theme/app_text_theme.dart';

class LoginInfoBanner extends StatelessWidget {
  const LoginInfoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.mainLight,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'auth.info_text'.tr(),
              style: AppTextTheme.labelSmall.copyWith(
                color: AppColors.mainAppColor,
              ),
            ),
          ),
          SizedBox(width: 8.w),
          Icon(
            Icons.info_outline,
            color: AppColors.mainAppColor,
            size: 18.sp,
          ),
        ],
      ),
    );
  }
}
