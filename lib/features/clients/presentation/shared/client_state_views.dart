import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_theme.dart';

/// حالة فاضية: أيقونة وعنوان ووصف، وزرار اختياري.
class ClientsEmptyView extends StatelessWidget {
  const ClientsEmptyView({
    super.key,
    required this.title,
    required this.subtitle,
    this.icon = Icons.people_outline,
    this.action,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Center(
      // `SingleChildScrollView` عشان لو المساحة قلّت (كيبورد مفتوح أو شاشة
      // قصيرة) المحتوى يسكرول بدل ما يعمل overflow. ومن غير LayoutBuilder
      // عشان يشتغل جوه `SliverFillRemaining` (بيسأل عن الـ intrinsic height).
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 40.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80.r,
              height: 80.r,
              decoration: const BoxDecoration(
                color: AppColors.mainLight,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 36.sp, color: AppColors.mainAppColor),
            ),
            SizedBox(height: 16.h),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextTheme.h4,
            ),
            SizedBox(height: 8.h),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: AppTextTheme.caption,
            ),
            if (action != null) ...[SizedBox(height: 20.h), action!],
          ],
        ),
      ),
    );
  }
}

/// حالة خطأ مع زرار إعادة المحاولة.
class ClientsErrorView extends StatelessWidget {
  const ClientsErrorView({super.key, required this.message, this.onRetry});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      // نفس سبب [ClientsEmptyView]: يسكرول لو المساحة قلّت.
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 40.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              size: 48.sp,
              color: AppColors.error,
            ),
            SizedBox(height: 16.h),
            Text(
              message,
              textAlign: TextAlign.center,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: AppTextTheme.body2,
            ),
            if (onRetry != null) ...[
              SizedBox(height: 20.h),
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: Icon(Icons.refresh, size: 18.sp),
                label: Text('common.retry'.tr()),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Shimmer بسيط بشكل كروت، بيتعرض أثناء التحميل الأول.
class ClientsLoadingView extends StatelessWidget {
  const ClientsLoadingView({super.key, this.itemCount = 6, this.height = 150});

  final int itemCount;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.all(16.w),
      physics: const NeverScrollableScrollPhysics(),
      itemCount: itemCount,
      separatorBuilder: (_, _) => SizedBox(height: 12.h),
      itemBuilder: (_, _) => Container(
        height: height.h,
        decoration: BoxDecoration(
          color: AppColors.bgTertiary,
          borderRadius: BorderRadius.circular(14.r),
        ),
      ),
    );
  }
}

/// مؤشر التحميل اللي بيظهر في آخر الليستة أثناء جلب صفحة جديدة.
class LoadMoreIndicator extends StatelessWidget {
  const LoadMoreIndicator({super.key, this.failed = false, this.onRetry});

  final bool failed;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      child: Center(
        child: failed
            ? TextButton.icon(
                onPressed: onRetry,
                icon: Icon(Icons.refresh, size: 16.sp),
                label: Text(
                  'common.load_more_failed'.tr(),
                  style: AppTextTheme.caption,
                ),
              )
            : SizedBox(
                width: 24.w,
                height: 24.w,
                child: const CircularProgressIndicator.adaptive(),
              ),
      ),
    );
  }
}
