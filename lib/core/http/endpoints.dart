part of 'http.dart';

abstract interface class Endpoints {
  static const String baseUrl = 'https://amantheone.runasp.net';

  // ─── Supplier auth ──────────────────────────────────────────
  static const String requestOtp = '/api/supplier/auth/request-otp';
  static const String verifyOtp = '/api/supplier/auth/verify-otp';
  
  static const String refreshToken =
      "https://amantheone.runasp.net/api/auth/refresh-token";
  static const String dashboardSummary = '/api/supplier/dashboard-summary';
  static const String invoices = '/api/supplier/invoices';
  static const String recentInvoices = '/api/supplier/invoices/recent';
  static String invoiceDetail(int id) => '/api/supplier/invoices/$id';
  static const String statement = '/api/supplier/statement';
  static const String getProfile = '/api/supplier/profile';
  static const String logout = "https://amantheone.runasp.net/api/auth/logout";

  // ─── Dashboard · Clients ────────────────────────────────────
  static const String clients = '/api/dashboard/clients';
  static const String clientsBlacklist = '/api/dashboard/clients/blacklist';

  static String clientDetails(int id) => '/api/dashboard/clients/$id';
  static String clientStatement(int clientId) =>
      '/api/dashboard/clients/$clientId/statement';
  static String clientContracts(int clientId) =>
      '/api/dashboard/clients/$clientId/contracts';
  static String clientPassword(int id) => '/api/dashboard/clients/$id/password';
  static String clientToggleActive(int id) =>
      '/api/dashboard/clients/$id/toggle-active';
}
