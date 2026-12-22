part of 'local_storage.dart';

/// تخزين الجلسة (التوكنات + الدور والصلاحيات) في `flutter_secure_storage`.
///
/// بيحتفظ بنسخة في الذاكرة عشان القراءة تبقى synchronous (الـ interceptor
/// والشاشات). لازم [load] يتنادى مرة عند الإقلاع قبل أي request.
class SessionStorage {
  SessionStorage([FlutterSecureStorage? secure])
      : _secure = secure ?? const FlutterSecureStorage();

  static const String _sessionKey = 'auth_session';

  final FlutterSecureStorage _secure;
  AuthSession? _session;

  /// الجلسة الحالية، و`null` لو مفيش تسجيل دخول.
  AuthSession? get session => _session;

  String? get accessToken => _session?.accessToken;

  /// بيقرا الجلسة المحفوظة. لو البيانات بايظة بيمسحها.
  Future<void> load() async {
    try {
      final raw = await _secure.read(key: _sessionKey);
      if (raw == null || raw.isEmpty) return;
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        final session = AuthSession.fromJson(decoded);
        _session = session.isValid ? session : null;
      }
    } catch (e) {
      loggerWarn('Failed to read saved session: $e');
      await clear();
    }
  }

  /// [persist] = `false` لما المستخدم يشيل "تذكرني": الجلسة بتفضل في
  /// الذاكرة بس، والتطبيق هيطلب تسجيل دخول تاني بعد ما يتقفل.
  Future<void> save(AuthSession session, {bool persist = true}) async {
    _session = session;
    if (persist) {
      await _secure.write(key: _sessionKey, value: jsonEncode(session));
    } else {
      await _secure.delete(key: _sessionKey);
    }
  }

  /// بيحدّث الجلسة الحالية ويكتبها لو كانت محفوظة.
  Future<void> update(AuthSession Function(AuthSession current) change) async {
    final current = _session;
    if (current == null) return;
    final persisted = await _secure.containsKey(key: _sessionKey);
    await save(change(current), persist: persisted);
  }

  Future<void> clear() async {
    _session = null;
    await _secure.delete(key: _sessionKey);
  }
}
