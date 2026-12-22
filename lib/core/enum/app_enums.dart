import 'package:easy_localization/easy_localization.dart';

/// ─────────────────────────────────────────────────────────────
/// الـ enums المشتركة اللي السيرفر بيرجعها كـ string.
///
/// القاعدة في كل الـ enums هنا: `fromApi` بترجع قيمة افتراضية آمنة
/// بدل ما ترمي exception، عشان أي قيمة جديدة من الـ API متكسرش الشاشة.
/// ─────────────────────────────────────────────────────────────

/// نوع السداد في العقد.
enum PaymentFrequency {
  monthly('Monthly', 'enums.frequency.monthly'),
  weekly('Weekly', 'enums.frequency.weekly'),
  biWeekly('BiWeekly', 'enums.frequency.bi_weekly'),
  quarterly('Quarterly', 'enums.frequency.quarterly'),
  yearly('Yearly', 'enums.frequency.yearly'),
  unknown('', 'enums.unknown');

  const PaymentFrequency(this.apiValue, this._key);

  final String apiValue;
  final String _key;

  String get label => _key.tr();

  static PaymentFrequency fromApi(dynamic value) {
    final raw = value?.toString();
    if (raw == null || raw.isEmpty) return PaymentFrequency.unknown;
    return PaymentFrequency.values.firstWhere(
      (e) => e.apiValue.toLowerCase() == raw.toLowerCase(),
      orElse: () => PaymentFrequency.unknown,
    );
  }
}

/// نوع الدفع: كاش أو آجل.
enum PaymentType {
  cash('Cash', 'enums.payment_type.cash'),
  deferred('Deferred', 'enums.payment_type.deferred'),
  unknown('', 'enums.unknown');

  const PaymentType(this.apiValue, this._key);

  final String apiValue;
  final String _key;

  String get label => _key.tr();

  bool get isCash => this == PaymentType.cash;

  static PaymentType fromApi(dynamic value) {
    final raw = value?.toString();
    if (raw == null || raw.isEmpty) return PaymentType.unknown;
    return PaymentType.values.firstWhere(
      (e) => e.apiValue.toLowerCase() == raw.toLowerCase(),
      orElse: () => PaymentType.unknown,
    );
  }
}

/// حالة العقد.
enum ContractStatus {
  active('Active', 'enums.contract_status.active'),
  completed('Completed', 'enums.contract_status.completed'),
  cancelled('Cancelled', 'enums.contract_status.cancelled'),
  defaulted('Defaulted', 'enums.contract_status.defaulted'),
  pending('Pending', 'enums.contract_status.pending'),
  unknown('', 'enums.unknown');

  const ContractStatus(this.apiValue, this._key);

  final String apiValue;
  final String _key;

  String get label => _key.tr();

  static ContractStatus fromApi(dynamic value) {
    final raw = value?.toString();
    if (raw == null || raw.isEmpty) return ContractStatus.unknown;
    return ContractStatus.values.firstWhere(
      (e) => e.apiValue.toLowerCase() == raw.toLowerCase(),
      orElse: () => ContractStatus.unknown,
    );
  }
}

/// حالة العميل بالنسبة للأقساط المتأخرة.
enum ClientStatus {
  newClient('New', 'enums.client_status.new'),
  onTrack('OnTrack', 'enums.client_status.on_track'),
  oneOverdue('OneOverdue', 'enums.client_status.one_overdue'),
  multipleOverdue('MultipleOverdue', 'enums.client_status.multiple_overdue'),
  unknown('', 'enums.unknown');

  const ClientStatus(this.apiValue, this._key);

  final String apiValue;
  final String _key;

  String get label => _key.tr();

  /// الحالات اللي محتاجة تنبيه بصري أحمر.
  bool get isOverdue =>
      this == ClientStatus.oneOverdue || this == ClientStatus.multipleOverdue;

  static ClientStatus fromApi(dynamic value) {
    final raw = value?.toString();
    if (raw == null || raw.isEmpty) return ClientStatus.unknown;
    return ClientStatus.values.firstWhere(
      (e) => e.apiValue.toLowerCase() == raw.toLowerCase(),
      orElse: () => ClientStatus.unknown,
    );
  }
}

/// تقييم العميل من A لـ D.
///
/// A = مفيش متأخر، B = قسط واحد، C = من 2 لـ 3، D = 4 أو أكتر.
/// `null` من الـ API معناها عميل ملهوش عقود → [ClientRating.none] ("جديد").
enum ClientRating {
  a('A', 'enums.rating.a'),
  b('B', 'enums.rating.b'),
  c('C', 'enums.rating.c'),
  d('D', 'enums.rating.d'),

  /// عميل ملهوش عقود — بيتعرض "جديد".
  none('', 'enums.rating.none');

  const ClientRating(this.apiValue, this._key);

  final String apiValue;
  final String _key;

  String get label => _key.tr();

  /// الحرف اللي بيتعرض جوه الـ badge، و"جديد" للعميل اللي ملهوش عقود.
  String get badgeText => this == ClientRating.none ? label : apiValue;

  static ClientRating fromApi(dynamic value) {
    final raw = value?.toString();
    if (raw == null || raw.isEmpty) return ClientRating.none;
    return ClientRating.values.firstWhere(
      (e) => e.apiValue.isNotEmpty && e.apiValue.toLowerCase() == raw.toLowerCase(),
      orElse: () => ClientRating.none,
    );
  }
}
