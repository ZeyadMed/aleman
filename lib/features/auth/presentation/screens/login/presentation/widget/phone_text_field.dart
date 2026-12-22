import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/theme/app_colors.dart';
import '../../../../../../../core/theme/app_text_theme.dart';

class PhoneTextField extends StatelessWidget {
  const PhoneTextField({super.key, required this.controller});

  final TextEditingController controller;

  // Egyptian phone format: 01[0125]XXXXXXXX (11 digits total).
  static final RegExp _egyptianPhoneRegex = RegExp(r'^01[0125][0-9]{8}$');

  String? _validate(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'auth.phone_required'.tr();
    if (v.length != 11) return 'auth.phone_length_error'.tr();
    if (!_egyptianPhoneRegex.hasMatch(v)) {
      return 'auth.phone_egyptian_error'.tr();
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            'auth.phone_label'.tr(),
            style: AppTextTheme.labelMedium,
          ),
        ),
        SizedBox(height: 6.h),
        TextFormField(
          controller: controller,
          keyboardType: TextInputType.number,
          textAlign: TextAlign.right,
          maxLength: 11,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(11),
          ],
          style: AppTextTheme.bodySmall.copyWith(fontSize: 13.sp),
          validator: _validate,
          decoration: InputDecoration(
            hintText: 'auth.phone_hint'.tr(),
            hintStyle: AppTextTheme.caption.copyWith(
              color: AppColors.textHint,
              fontSize: 12.sp,
            ),
            counterText: '',
            isDense: true,
            contentPadding:
                EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
            prefixIcon: Icon(
              Icons.phone_android,
              size: 16.sp,
              color: AppColors.textHint,
            ),
            errorStyle: AppTextTheme.caption.copyWith(
              color: AppColors.error,
              fontSize: 11.sp,
            ),
          ),
        ),
      ],
    );
  }
}
