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

  // ─── Dashboard · Contracts (المبيعات) ───────────────────────
  /// `GET` الليستة، و`POST` إنشاء عقد من المخزن.
  static const String contracts = '/api/dashboard/contracts';

  /// `POST` إنشاء عقد مباشر (من غير مخزن).
  static const String directContracts = '/api/dashboard/contracts/direct';

  /// `PUT` تعديل عقد من المخزن، و`DELETE` حذف عقد ملغي.
  static String contract(int id) => '/api/dashboard/contracts/$id';

  /// `PUT` تعديل عقد مباشر.
  static String directContract(int id) =>
      '/api/dashboard/contracts/direct/$id';
  static String contractDetails(int id) =>
      '/api/dashboard/contracts/$id/details';

  /// `POST` إلغاء العقد (نفس `/return`).
  static String contractCancel(int id) =>
      '/api/dashboard/contracts/$id/cancel';

  // ─── Installments (الأقساط والتحصيل) ─────────────────────────
  // ⚠️ المسار `/api/installments` مش `/api/dashboard`.

  /// `POST` تحصيل دفعة على العقد — السيرفر بيوزّعها على الأقساط بالترتيب.
  static const String installmentsPay = '/api/installments/pay';

  /// `PUT` تعديل دفعة، و`DELETE` حذفها. [voucherId] = `payments[].id`.
  static String installmentPayment(int voucherId) =>
      '/api/installments/payments/$voucherId';

  /// `POST` إلغاء كل الدفعات اللي لمست القسط ده.
  static String installmentCancelPayment(int installmentId) =>
      '/api/installments/$installmentId/cancel-payment';

  // ─── Dashboard · Lookups ────────────────────────────────────
  static const String productsLookup = '/api/dashboard/products/lookup';
  static const String warehousesLookup = '/api/dashboard/warehouses/lookup';
  static const String treasuriesLookup = '/api/dashboard/treasuries/lookup';
  static const String representativesLookup =
      '/api/dashboard/representatives/lookup';
  static const String suppliersLookup = '/api/dashboard/suppliers/lookup';

  // ─── Dashboard · Client orders (طلبات تطبيق العملاء) ─────────
  static const String clientOrders = '/api/dashboard/client-orders';
  static String clientOrderReject(int id) =>
      '/api/dashboard/client-orders/$id/reject';
  static String clientOrderConvert(int id) =>
      '/api/dashboard/client-orders/$id/convert-to-contract';
}
