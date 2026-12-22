import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_theme.dart';

/// مكان مؤقت لشاشات العقود لحد ما Prompt 2 يتنفّذ.
///
/// موجود عشان التنقّل من موديول العملاء يشتغل من دلوقتي. لما الشاشات
/// الحقيقية تتعمل، امسح الملف ده.
class ContractPlaceholderView extends StatelessWidget {
  const ContractPlaceholderView({super.key, required this.reference});

  /// المرجع اللي اتفتحت بيه الشاشة (رقم العقد أو العميل) — للتأكد إن
  /// التنقّل بيبعت البيانات الصح.
  final String reference;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.construction_outlined,
              size: 48.sp,
              color: AppColors.textHint,
            ),
            SizedBox(height: 16.h),
            Text(
              'contracts.coming_soon'.tr(),
              textAlign: TextAlign.center,
              style: AppTextTheme.body1,
            ),
            SizedBox(height: 8.h),
            Text(reference, style: AppTextTheme.caption),
          ],
        ),
      ),
    );
  }
}
