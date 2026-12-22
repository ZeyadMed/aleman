part of 'http.dart';

abstract interface class Endpoints {
  static const String baseUrl = 'https://amantheone.runasp.net';

  // ─── Auth ───────────────────────────────────────────────────
  static const String login = '/api/dashboard/auth/login';

  /// ⚠️ `/api/auth` مش `/api/dashboard` — نفس الكلام لـ [logout].
  static const String refreshToken = '/api/auth/refresh-token';
  static const String logout = '/api/auth/logout';

  /// `{ userId, userName, email, role, permissions[] }` — بيتنادى في الـ splash.
  static const String myPermissions = '/api/dashboard/auth/me/permissions';

  // ─── Dashboard · Home (الشاشة الرئيسية) ─────────────────────
  static const String homeSummary = '/api/dashboard/home-summary';
  static const String profitsLast6Months =
      '/api/dashboard/charts/profits-last-6-months';
  static const String topClientsThisMonth =
      '/api/dashboard/clients/top-this-month';

  /// Paginated: `pageIndex` و`pageSize` (أقصى قيمة 50).
  static const String installmentsDueThisWeek =
      '/api/dashboard/installments/due-this-week';

  /// تقيل على السيرفر — بيتحمّل في شاشته بس. بيرجع 403 للمندوب.
  static const String balanceCheck = '/api/dashboard/balance-check';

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
