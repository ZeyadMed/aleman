import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../../core/bloc/paginated_bloc/exports.dart';
import '../../../../../../../core/enum/status.dart';
import '../../../../../../../core/theme/app_colors.dart';
import '../../../../../../../core/theme/app_text_theme.dart';
import '../../data/login_model_request.dart';
import '../logic/login_bloc.dart';

class LoginListener extends StatelessWidget {
  const LoginListener({
    super.key,
    required this.phone,
    required this.child,
  });

  final String Function() phone;
  final Widget child;

  void _showSnack(BuildContext context, String message, Color color) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
            textAlign: TextAlign.center,
            style: AppTextTheme.caption.copyWith(
              color: Colors.white,
              fontSize: 11.sp,
            ),
          ),
          backgroundColor: color,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
          margin: EdgeInsets.symmetric(horizontal: 40.w, vertical: 8.h),
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginBloc, BaseState<RequestOtpResponse>>(
      listener: (context, state) {
        if (state.status == Status.success) {
          // Always show the Arabic translation rather than the API's
          // English "OTP sent successfully." message.
          _showSnack(
            context,
            'auth.otp_sent_success'.tr(),
            AppColors.success,
          );

          final expires = state.data?.expiresAtUtc?.toIso8601String() ?? '';
          context.go(
            '/otp?phone=${phone()}&expires=${Uri.encodeComponent(expires)}',
          );
        } else if (state.status == Status.failure) {
          _showSnack(
            context,
            state.errorMessage ?? 'common.error'.tr(),
            AppColors.error,
          );
        }
      },
      child: child,
    );
  }
}
