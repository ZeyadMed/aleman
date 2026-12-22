import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/helpers/helpers.dart';
import '../../../../../../../core/theme/app_colors.dart';
import '../../../../../../../core/theme/app_text_theme.dart';
import '../../../../../../../core/widgets/widgets.dart';

/// حقل في فورم العميل: عنوان فوق (مع * للمطلوب) و`CustomTextFormField`.
class ClientFormField extends StatelessWidget {
  const ClientFormField({
    super.key,
    required this.label,
    required this.controller,
    this.required = false,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.inputFormatters,
    this.prefixIcon,
    this.maxLines = 1,
  });

  /// مفتاح ترجمة — بيستخدم كـ label وكـ hint.
  final String label;
  final TextEditingController controller;
  final bool required;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final IconData? prefixIcon;
  final int maxLines;

  /// للتليفون: أرقام إنجليزية بس، 11 رقم.
  static List<TextInputFormatter> phoneFormatters() => [
        EnglishDigitsInputFormatter(),
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(11),
      ];

  /// للرقم القومي: أرقام إنجليزية بس، 14 رقم.
  static List<TextInputFormatter> nationalIdFormatters() => [
        EnglishDigitsInputFormatter(),
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(14),
      ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text.rich(
          TextSpan(
            text: label.tr(),
            children: [
              if (required)
                const TextSpan(
                  text: ' *',
                  style: TextStyle(color: AppColors.error),
                ),
            ],
          ),
          style: AppTextTheme.caption.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 6.h),
        CustomTextFormField(
          controller: controller,
          hintText: label,
          validator: validator,
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          prefixIcon: prefixIcon,
          borderColor: AppColors.border,
          backgroundColor: AppColors.bgSecondary,
          borderRadius: 12.r,
          maxLines: maxLines,
        ),
      ],
    );
  }
}
