import 'package:equatable/equatable.dart';

/// جلسة المستخدم الحالية — بترجع من `POST /api/dashboard/auth/login`.
///
/// بتتخزّن كلها في `flutter_secure_storage` (مش SharedPreferences)، وبتتحدّث
/// مع كل refresh للتوكن ومع `me/permissions` عند فتح التطبيق.
class AuthSession extends Equatable {
  final String accessToken;

  /// فاضي في جلسة الـ impersonation — مفيش refresh فيها.
  final String refreshToken;
  final String userId;
  final String email;
  final String userName;
  final String role;
  final List<String> permissions;
  final DateTime? expiresAtUtc;

  /// الأدمن بيتصفّح كمستخدم تاني: بيظهر شريط ثابت، ولما توصل
  /// [expiresAtUtc] بيحصل logout مباشرة.
  final bool isImpersonation;
  final String? impersonatedByUserId;

  const AuthSession({
    required this.accessToken,
    this.refreshToken = '',
    this.userId = '',
    this.email = '',
    this.userName = '',
    this.role = '',
    this.permissions = const [],
    this.expiresAtUtc,
    this.isImpersonation = false,
    this.impersonatedByUserId,
  });

  /// من `data` بتاع رد الـ login، أو من النسخة المخزّنة ([toJson]).
  factory AuthSession.fromJson(Map<String, dynamic> json) {
    final rawPermissions = json['permissions'];
    return AuthSession(
      accessToken: json['accessToken']?.toString() ?? '',
      refreshToken: json['refreshToken']?.toString() ?? '',
      userId: json['userId']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      userName: json['userName']?.toString() ?? '',
      role: json['role']?.toString() ?? '',
      permissions: rawPermissions is List
          ? rawPermissions
              .map((e) => e.toString())
              .where((e) => e.isNotEmpty)
              .toList()
          : const [],
      expiresAtUtc: DateTime.tryParse(json['expiresAtUtc']?.toString() ?? ''),
      isImpersonation: json['isImpersonation'] as bool? ?? false,
      impersonatedByUserId: json['impersonatedByUserId']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'accessToken': accessToken,
        'refreshToken': refreshToken,
        'userId': userId,
        'email': email,
        'userName': userName,
        'role': role,
        'permissions': permissions,
        'expiresAtUtc': expiresAtUtc?.toIso8601String(),
        'isImpersonation': isImpersonation,
        'impersonatedByUserId': impersonatedByUserId,
      };

  bool get isValid => accessToken.isNotEmpty;

  /// في جلسة الـ impersonation بس: الوقت عدّى `expiresAtUtc`؟
  bool get isImpersonationExpired =>
      isImpersonation &&
      expiresAtUtc != null &&
      !DateTime.now().toUtc().isBefore(expiresAtUtc!.toUtc());

  /// بعد `refresh-token`: التوكنين بيتغيّروا مع كل تجديد.
  AuthSession withTokens({
    required String accessToken,
    required String refreshToken,
  }) =>
      _copy(accessToken: accessToken, refreshToken: refreshToken);

  /// بعد `me/permissions`.
  AuthSession withProfile({
    String? userName,
    String? email,
    String? role,
    List<String>? permissions,
  }) =>
      _copy(
        userName: userName,
        email: email,
        role: role,
        permissions: permissions,
      );

  AuthSession _copy({
    String? accessToken,
    String? refreshToken,
    String? userName,
    String? email,
    String? role,
    List<String>? permissions,
  }) =>
      AuthSession(
        accessToken: accessToken ?? this.accessToken,
        refreshToken: refreshToken ?? this.refreshToken,
        userId: userId,
        email: email ?? this.email,
        userName: userName ?? this.userName,
        role: role ?? this.role,
        permissions: permissions ?? this.permissions,
        expiresAtUtc: expiresAtUtc,
        isImpersonation: isImpersonation,
        impersonatedByUserId: impersonatedByUserId,
      );

  @override
  List<Object?> get props => [
        accessToken,
        refreshToken,
        userId,
        email,
        userName,
        role,
        permissions,
        expiresAtUtc,
        isImpersonation,
        impersonatedByUserId,
      ];
}
