import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_theme.dart';
import '../../../../core/widgets/common_widget/loading_button.dart';

/// زرار الحفظ/التأكيد بنفس شكل `LoginSubmitButton`، مع حالة تحميل.
class ClientSubmitButton extends StatelessWidget {
  const ClientSubmitButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.loading = false,
    this.color = AppColors.mainAppColor,
  });

  final String label;
  final VoidCallback onPressed;
  final bool loading;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: loading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        disabledBackgroundColor: color,
        minimumSize: Size(double.infinity, 52.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14.r),
        ),
      ),
      child: loading
          ? LoadingButton(color: Colors.white, size: 32.sp)
          : Text(label, style: AppTextTheme.button),
    );
  }
}
