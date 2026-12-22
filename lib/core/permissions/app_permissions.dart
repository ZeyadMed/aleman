part of 'permissions.dart';

/// أسماء الصلاحيات زي ما السيرفر بيرجعها بالظبط.
///
/// **ممنوع** صلاحية مكتوبة inline في أي شاشة — استخدم الثوابت دي.
abstract final class AppPermissions {
  const AppPermissions._();

  // ─── الرئيسية ─────────────────────────────────────────────
  static const String dashboardView = 'Dashboard.View';

  // ─── العملاء ──────────────────────────────────────────────
  static const String clientsView = 'Clients.View';
  static const String clientsFullAccess = 'Clients.FullAccess';
}

/// أدوار المستخدم.
abstract final class AppRoles {
  const AppRoles._();

  static const String admin = 'Admin';
  static const String representative = 'Representative';
}
