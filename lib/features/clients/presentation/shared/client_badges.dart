import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/enum/app_enums.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_theme.dart';

/// Chip صغيرة بلون خلفية فاتح ونص بلون أغمق — الأساس لكل الـ badges.
class ClientChip extends StatelessWidget {
  const ClientChip({
    super.key,
    required this.label,
    required this.color,
    required this.background,
    this.icon,
  });

  final String label;
  final Color color;
  final Color background;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12.sp, color: color),
            SizedBox(width: 4.w),
          ],
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextTheme.caption.copyWith(
              color: color,
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// Badge تقييم العميل (A / B / C / D)، و"جديد" للعميل اللي ملهوش عقود.
class ClientRatingBadge extends StatelessWidget {
  const ClientRatingBadge({super.key, required this.rating});

  final ClientRating rating;

  /// لون كل تقييم: أخضر للمنتظم ولحد أحمر للمتعثر.
  (Color, Color) get _colors => switch (rating) {
        ClientRating.a => (AppColors.success, AppColors.successLight),
        ClientRating.b => (AppColors.info, AppColors.infoLight),
        ClientRating.c => (AppColors.warning, AppColors.warningLight),
        ClientRating.d => (AppColors.error, AppColors.errorLight),
        ClientRating.none => (AppColors.textSecondary, AppColors.bgTertiary),
      };

  @override
  Widget build(BuildContext context) {
    final (color, background) = _colors;

    // العميل اللي ملهوش عقود بياخد كلمة "جديد" بدل حرف.
    if (rating == ClientRating.none) {
      return ClientChip(
        label: rating.badgeText,
        color: color,
        background: background,
      );
    }

    return Container(
      width: 22.r,
      height: 22.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: background, shape: BoxShape.circle),
      child: Text(
        rating.badgeText,
        style: AppTextTheme.caption.copyWith(
          color: color,
          fontSize: 12.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

/// Chip حالة العميل (منتظم / متأخر / جديد).
class ClientStatusChip extends StatelessWidget {
  const ClientStatusChip({super.key, required this.status});

  final ClientStatus status;

  (Color, Color) get _colors => switch (status) {
        ClientStatus.newClient => (AppColors.info, AppColors.infoLight),
        ClientStatus.onTrack => (AppColors.success, AppColors.successLight),
        ClientStatus.oneOverdue => (AppColors.warning, AppColors.warningLight),
        ClientStatus.multipleOverdue => (AppColors.error, AppColors.errorLight),
        ClientStatus.unknown => (AppColors.textSecondary, AppColors.bgTertiary),
      };

  @override
  Widget build(BuildContext context) {
    if (status == ClientStatus.unknown) return const SizedBox.shrink();

    final (color, background) = _colors;
    return ClientChip(
      label: status.label,
      color: color,
      background: background,
    );
  }
}

/// Badge "معطّل" للعميل غير النشط.
class ClientInactiveBadge extends StatelessWidget {
  const ClientInactiveBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return ClientChip(
      label: 'clients.inactive'.tr(),
      color: AppColors.textSecondary,
      background: AppColors.bgTertiary,
      icon: Icons.block,
    );
  }
}

/// Chip حالة العقد.
class ContractStatusChip extends StatelessWidget {
  const ContractStatusChip({super.key, required this.status});

  final ContractStatus status;

  (Color, Color) get _colors => switch (status) {
        ContractStatus.active => (AppColors.success, AppColors.successLight),
        ContractStatus.completed => (AppColors.info, AppColors.infoLight),
        ContractStatus.pending => (AppColors.warning, AppColors.warningLight),
        ContractStatus.cancelled => (
            AppColors.textSecondary,
            AppColors.bgTertiary
          ),
        ContractStatus.defaulted => (AppColors.error, AppColors.errorLight),
        ContractStatus.unknown => (
            AppColors.textSecondary,
            AppColors.bgTertiary
          ),
      };

  @override
  Widget build(BuildContext context) {
    if (status == ContractStatus.unknown) return const SizedBox.shrink();

    final (color, background) = _colors;
    return ClientChip(
      label: status.label,
      color: color,
      background: background,
    );
  }
}
