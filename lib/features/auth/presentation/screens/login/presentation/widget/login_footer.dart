import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/theme/app_colors.dart';
import '../../../../../../../core/theme/app_text_theme.dart';

class LoginFooter extends StatelessWidget {
  const LoginFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'auth.not_registered'.tr(),
          style: AppTextTheme.bodySmall,
        ),
        SizedBox(height: 4.h),
        Text(
          'auth.contact_number'.tr(),
          style: AppTextTheme.labelSmall.copyWith(
            color: AppColors.mainAppColor,
          ),
        ),
      ],
    );
  }
}
