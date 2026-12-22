import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../features/auth/models/auth_session.dart';
import '../../main.dart';
import '../enum/snack_bar_enum.dart';
import '../extensions/extensions.dart';
import '../local_storage/local_storage.dart';
import '../permissions/permissions.dart';
import '../router/app_router.dart';

/// مصدر الحقيقة للجلسة الحالية.
///
/// أي تغيير في الجلسة (login، refresh، `me/permissions`، logout) بيعدّي من
/// هنا، فبيتكتب في [SessionStorage] ويتحدّث [PermissionsService] و[session]
/// (الشريط الثابت بتاع الـ impersonation بيسمع له) في نفس الوقت.
///
/// بيتسجّل `registerLazySingleton`.
class SessionManager {
  SessionManager(this._storage, this._permissions) {
    _sync();
  }

  final SessionStorage _storage;
  final PermissionsService _permissions;

  /// الجلسة الحالية للـ widgets اللي محتاجة تتحدّث لما تتغيّر.
  final ValueNotifier<AuthSession?> session = ValueNotifier(null);

  Timer? _impersonationTimer;
  bool _expiring = false;

  AuthSession? get current => _storage.session;

  bool get isLoggedIn => current?.isValid ?? false;

  /// بعد تسجيل الدخول. [remember] = "تذكرني".
  Future<void> start(AuthSession newSession, {bool remember = true}) async {
    await _storage.save(newSession, persist: remember);
    _sync();
  }

  /// بعد `refresh-token` — التوكنين الجداد مكان القدام.
  Future<void> updateTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await _storage.update(
      (s) => s.withTokens(accessToken: accessToken, refreshToken: refreshToken),
    );
    _sync();
  }

  /// بعد `me/permissions` في الـ splash.
  Future<void> updateProfile({
    String? userName,
    String? email,
    String? role,
    List<String>? permissions,
  }) async {
    await _storage.update(
      (s) => s.withProfile(
        userName: userName,
        email: email,
        role: role,
        permissions: permissions,
      ),
    );
    _sync();
  }

  /// بيمسح الجلسة من غير تنقّل — تسجيل الخروج العادي (الـ listener هو
  /// اللي بيودّي لشاشة الدخول).
  Future<void> clear() async {
    await _storage.clear();
    _sync();
  }

  /// الجلسة انتهت من غير ما المستخدم يطلب (الـ refresh فشل، أو وقت الـ
  /// impersonation خلص): بيمسحها ويودّي لشاشة الدخول برسالة.
  ///
  /// بيتنادى من الـ interceptor، فمفيش `BuildContext` — بيستخدم الـ router
  /// مباشرة. لو اتنادى كذا مرة في نفس الوقت بيتنفّذ مرة واحدة.
  Future<void> expire() async {
    if (_expiring || current == null) return;
    _expiring = true;
    try {
      await clear();
      AppRouter.router.go(AppRouter.login);
      navigatorKey.currentContext?.showTopSnackBar(
        message: 'انتهت صلاحية الجلسة، يرجى تسجيل الدخول مرة أخرى',
        type: SnackBarType.error,
      );
    } finally {
      _expiring = false;
    }
  }

  void _sync() {
    final s = current;
    session.value = s;
    if (s == null) {
      _permissions.clear();
    } else {
      _permissions.load(permissions: s.permissions, role: s.role);
    }
    _scheduleImpersonationExpiry(s);
  }

  /// جلسة الـ impersonation ملهاش refresh token، فلما توصل `expiresAtUtc`
  /// بيحصل logout مباشرة.
  void _scheduleImpersonationExpiry(AuthSession? s) {
    _impersonationTimer?.cancel();
    _impersonationTimer = null;

    final expiresAt = s?.expiresAtUtc;
    if (s == null || !s.isImpersonation || expiresAt == null) return;

    final remaining = expiresAt.toUtc().difference(DateTime.now().toUtc());
    _impersonationTimer = Timer(
      remaining.isNegative ? Duration.zero : remaining,
      () => unawaited(expire()),
    );
  }
}
