import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_theme.dart';

/// حقل البحث في ليستة العملاء والقائمة السوداء.
///
/// الـ debounce نفسه متعمول في الـ bloc، فالـ widget دي بتبعت كل تغيير
/// على طول من غير تأخير محلي.
class ClientSearchBar extends StatelessWidget {
  const ClientSearchBar({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      style: AppTextTheme.body2,
      decoration: InputDecoration(
        hintText: 'clients.search_hint'.tr(),
        hintStyle: AppTextTheme.caption.copyWith(color: AppColors.textHint),
        prefixIcon: Icon(Icons.search, size: 20.sp, color: AppColors.textHint),
        suffixIcon: ValueListenableBuilder<TextEditingValue>(
          valueListenable: controller,
          builder: (context, value, _) {
            if (value.text.isEmpty) return const SizedBox.shrink();
            return IconButton(
              onPressed: onClear,
              icon: Icon(Icons.close, size: 18.sp),
              color: AppColors.textHint,
            );
          },
        ),
        filled: true,
        fillColor: AppColors.bgSecondary,
        isDense: true,
        contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(color: AppColors.mainAppColor),
        ),
      ),
    );
  }
}
