import 'dart:async';
import 'dart:math' as math;
import 'package:aleman/core/service_locator/init/init.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:aleman/core/local_storage/local_storage.dart';
import 'package:aleman/core/router/app_router.dart';
import '../../../../core/theme/app_text_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  // Animation Controllers
  late final AnimationController _entryCtrl;
  late final AnimationController _loopCtrl;

  // Logo Animations
  late final Animation<double> _logoScale;
  late final Animation<double> _logoRotate;
  late final Animation<double> _logoFade;

  // Text Animations
  late final Animation<double> _subtitleFade;
  late final Animation<Offset> _subtitleSlide;

  late final Animation<double> _loaderFade;

  @override
  void initState() {
    super.initState();

    /// Entrance Animation
    _entryCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    /// Background Loop Animation
    _loopCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    )..repeat(reverse: true);

    // Logo Animations
    _logoScale = CurvedAnimation(
      parent: _entryCtrl,
      curve: const Interval(0.0, 0.55, curve: Curves.elasticOut),
    );

    _logoRotate = Tween<double>(begin: -0.35, end: 0).animate(
      CurvedAnimation(
        parent: _entryCtrl,
        curve: const Interval(0.0, 0.55, curve: Curves.easeOutBack),
      ),
    );

    _logoFade = CurvedAnimation(
      parent: _entryCtrl,
      curve: const Interval(0.0, 0.3, curve: Curves.easeIn),
    );

    // Subtitle
    _subtitleFade = CurvedAnimation(
      parent: _entryCtrl,
      curve: const Interval(0.6, 0.85, curve: Curves.easeIn),
    );

    _subtitleSlide =
        Tween<Offset>(begin: const Offset(0, 0.8), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _entryCtrl,
            curve: const Interval(0.6, 0.9, curve: Curves.easeOutCubic),
          ),
        );

    // Loader
    _loaderFade = CurvedAnimation(
      parent: _entryCtrl,
      curve: const Interval(0.8, 1.0, curve: Curves.easeIn),
    );

    _entryCtrl.forward();

    /// IMPORTANT:
    /// نفس اللوجك القديم بدون أي تغيير
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _navigate();
    });
  }

  Future<void> _navigate() async {
    // نفس التوقيت القديم
    await Future.delayed(const Duration(milliseconds: 2400));

    const hive = HiveServiceImpl.instance;
    final token = hive.getAccessToken();
    final hasFullToken = token != null && token.accessToken.isNotEmpty;
    final simpleToken = hive.getSimpleToken();

    final loggedIn =
        (hasFullToken && simpleToken != null) ||
        (simpleToken != null && simpleToken.isNotEmpty) ||
        hive.isLoggedIn;

    debugPrint(
      'Splash: hasFullToken=$hasFullToken, simpleToken=$simpleToken, isLoggedIn=$loggedIn',
    );

    if (!loggedIn) {
      if (!mounted) return;
      debugPrint('Splash: Navigating to LOGIN');
      context.go(AppRouter.login);
      return;
    }

    final accessToken = hasFullToken
        ? token.accessToken
        : (hive.getSimpleToken() ?? '');

    if (accessToken.isNotEmpty) {
      getIt<Dio>().options.headers['Authorization'] = 'Bearer $accessToken';
    }

    if (!mounted) return;

    debugPrint('Splash: Navigating to HOME');
    context.go(AppRouter.home);
  }

  @override
  void dispose() {
    _entryCtrl.dispose();
    _loopCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _loopCtrl,
        builder: (context, child) {
          final t = _loopCtrl.value;

          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: [
                  Color.lerp(
                    const Color(0xff1B5FA8),
                    const Color(0xff2470C4),
                    t,
                  )!,
                  Color.lerp(
                    const Color(0xff0C447C),
                    const Color(0xff093A6B),
                    t,
                  )!,
                ],
              ),
            ),
            child: child,
          );
        },
        child: Stack(
          children: [
            /// Floating Circles
            AnimatedBuilder(
              animation: _loopCtrl,
              builder: (context, _) {
                final t = _loopCtrl.value;

                return Stack(
                  children: [
                    Positioned(
                      top: -80.h + (10.h * t),
                      right: -80.w - (12.w * t),
                      child: Transform.rotate(
                        angle: t * math.pi,
                        child: _circle(240.w, 0.07),
                      ),
                    ),

                    Positioned(
                      bottom: -50.h - (14.h * t),
                      left: -50.w + (10.w * t),
                      child: Transform.rotate(
                        angle: -t * math.pi,
                        child: _circle(180.w, 0.05),
                      ),
                    ),

                    Positioned(
                      top: 120.h + (18.h * (1 - t)),
                      left: 30.w,
                      child: _circle(70.w, 0.06),
                    ),
                  ],
                );
              },
            ),

            /// Main Content
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// Logo
                  FadeTransition(
                    opacity: _logoFade,
                    child: ScaleTransition(
                      scale: _logoScale,
                      child: AnimatedBuilder(
                        animation: _logoRotate,
                        builder: (context, child) {
                          return Transform.rotate(
                            angle: _logoRotate.value,
                            child: child,
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.all(18.w),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.15),
                                blurRadius: 25,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Image.asset(
                            'assets/svg/logo_app.png',
                            width: 160.w,
                            height: 160.w,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 30.h),
                  FadeTransition(
                    opacity: _subtitleFade,
                    child: SlideTransition(
                      position: _subtitleSlide,
                      child: Text(
                        'الإيمان بوابه الموردين',
                        style: AppTextTheme.bodyMedium.copyWith(
                          color: Colors.white.withValues(alpha: 0.8),
                          fontSize: 15.sp,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            /// Bottom Loader
            Positioned(
              bottom: 150.h,
              left: 0,
              right: 0,
              child: FadeTransition(
                opacity: _loaderFade,
                child: Center(child: _LoadingDots(controller: _loopCtrl)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _circle(double size, double opacity) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white.withValues(alpha: opacity),
          width: size * 0.18,
        ),
      ),
    );
  }
}

class _LoadingDots extends StatelessWidget {
  const _LoadingDots({required this.controller});

  final AnimationController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (i) {
            final phase = (controller.value + (i * 0.2)) % 1.0;

            final scale = 0.6 + (math.sin(phase * math.pi) * 0.6);

            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w),
              child: Transform.scale(
                scale: scale,
                child: Container(
                  width: 9.w,
                  height: 9.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(
                      alpha: 0.4 + (scale - 0.6) * 0.6,
                    ),
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}
