part of "helpers.dart";

/// ─────────────────────────────────────────────────────────────
/// تنسيق الأرقام والتواريخ المستخدم في كل الشاشات.
///
/// القاعدة: أي مبلغ أو تاريخ بيتعرض للمستخدم لازم يعدّي من هنا،
/// عشان الشكل يفضل موحّد في التطبيق كله.
/// ─────────────────────────────────────────────────────────────
abstract final class AppFormat {
  const AppFormat._();

  static final NumberFormat _money = NumberFormat('#,##0.##', 'en');
  static final NumberFormat _int = NumberFormat('#,##0', 'en');
  static final DateFormat _date = DateFormat('yyyy/MM/dd', 'en');
  static final DateFormat _dateTime = DateFormat('yyyy/MM/dd - hh:mm a', 'en');

  /// مبلغ من غير عملة: `21000` → `21,000`.
  static String number(num? value) {
    if (value == null) return '-';
    return _money.format(value);
  }

  static String integer(num? value) => value == null ? '-' : _int.format(value);

  /// مبلغ بالعملة: `21000` → `21,000 ج.م`.
  static String money(num? value) {
    if (value == null) return '-';
    return '${_money.format(value)} ${'common.currency'.tr()}';
  }

  /// تاريخ قصير: `2026/10/15`.
  static String date(DateTime? value) =>
      value == null ? '-' : _date.format(value);

  static String dateTime(DateTime? value) =>
      value == null ? '-' : _dateTime.format(value);

  /// بتحوّل أي قيمة جاية من الـ API لـ [DateTime]، و`null` لو مش صالحة.
  static DateTime? parseDate(dynamic value) {
    if (value == null) return null;
    if (value is DateTime) return value;
    return DateTime.tryParse(value.toString());
  }

  /// رقم موبايل مصري بصيغة واتساب الدولية من غير `+`.
  ///
  /// `01012345678` → `201012345678`. بيشيل أي رموز أو مسافات الأول.
  static String whatsappNumber(String? phone) {
    if (phone == null) return '';
    final digits = phone.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return '';
    if (digits.startsWith('20')) return digits;
    if (digits.startsWith('0')) return '20${digits.substring(1)}';
    return '20$digits';
  }

  /// أول حرف من الاسم، للـ avatar اللي مفيش ليها صورة.
  static String initial(String? name) {
    final trimmed = name?.trim() ?? '';
    if (trimmed.isEmpty) return '؟';
    return trimmed.characters.first;
  }
}

/// بيحوّل الأرقام العربية لإنجليزية أثناء الكتابة.
///
/// حطه في `inputFormatters` لأي حقل أرقام (تليفون، رقم قومي...) عشان
/// المستخدم يقدر يكتب بالكيبورد العربي من غير ما الـ validation تفشل.
class EnglishDigitsInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final converted = newValue.text.toEnglishDigits;
    if (converted == newValue.text) return newValue;

    // التحويل حرف بحرف، فطول النص وموضع المؤشر مبيتغيروش.
    return newValue.copyWith(text: converted);
  }
}
