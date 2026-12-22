import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/theme/app_colors.dart';
import '../../../../../../../core/theme/app_text_theme.dart';

/// تأكيد الحذف — الحذف مينفعش يترجع.
abstract final class DeleteClientDialog {
  const DeleteClientDialog._();

  /// بترجع `true` لو المستخدم أكّد.
  static Future<bool> show(BuildContext context, {required String name}) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        title: Text('clients.delete_confirm_title'.tr(), style: AppTextTheme.h4),
        content: Text(
          'clients.delete_confirm_body'.tr(namedArgs: {'name': name}),
          style: AppTextTheme.body2,
        ),
        actionsPadding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 12.h),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(
              'common.cancel'.tr(),
              style: AppTextTheme.body2.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: FilledButton.styleFrom(backgroundColor: AppColors.error),
            child: Text('common.delete'.tr(), style: AppTextTheme.buttonSmall),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }
}
