import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../features/auth/models/auth_session.dart';
import '../../service_locator/init/init.dart';
import '../../session/session_manager.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_theme.dart';

/// شريط ثابت فوق كل الشاشات في جلسة الـ impersonation:
/// "أنت تتصفح كـ {userName}".
///
/// متحطوط في `MaterialApp.builder`، فبيظهر ويختفي لوحده مع تغيّر الجلسة.
/// لما يظهر بياخد الـ notch، وبيشيل الـ padding العلوي من الشاشة اللي تحته
/// عشان متتزحلقش مرتين.
class ImpersonationBanner extends StatelessWidget {
  const ImpersonationBanner({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AuthSession?>(
      valueListenable: getIt<SessionManager>().session,
      builder: (context, session, _) {
        if (session == null || !session.isImpersonation) return child;

        final topInset = MediaQuery.of(context).padding.top;
        return Column(
          children: [
            Material(
              color: AppColors.warning,
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(
                  16.w,
                  topInset + 6.h,
                  16.w,
                  6.h,
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.visibility_outlined,
                      size: 16.sp,
                      color: AppColors.whiteColor,
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Text(
                        'auth.impersonation_banner'.tr(
                          namedArgs: {'name': session.userName},
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextTheme.caption.copyWith(
                          color: AppColors.whiteColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: child,
              ),
            ),
          ],
        );
      },
    );
  }
}
