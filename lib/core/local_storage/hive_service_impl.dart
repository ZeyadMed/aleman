part of "local_storage.dart";

class HiveServiceImpl implements ITokenCache, IThemeCache, IUserCache {
  // ---------------------- Boxes ----------------------
  static const String userBoxName = 'user_box';
  static const String tokenBoxName = 'token_box';
  static const String themeBoxName = 'theme_box';
  static const String deviceBoxName = 'device_box';

  // ----------------------- Keys ----------------------
  static const String currentUserKey = 'current_user';
  static const String accessTokenKey = 'access_token';
  static const String themeModeKey = 'theme_mode';
  static const String deviceIdKey = 'device_id';

  static Box<String>? _themeBox;
 
  static Box<UserToken>? _tokenBox;
  static Box<String>? _deviceBox;
  static Box<String>? _userBox;

  const HiveServiceImpl._();

  static const HiveServiceImpl instance = HiveServiceImpl._();

  static Future<void> init() async {
    await Hive.initFlutter();

    Hive.registerAdapter(UserTokenAdapter());
 
    _tokenBox = await Hive.openBox<UserToken>(tokenBoxName);
    _themeBox = await Hive.openBox<String>(themeBoxName);
    _deviceBox = await Hive.openBox<String>(deviceBoxName);
    _userBox = await Hive.openBox<String>(userBoxName);
    await Hive.openBox<String>('auth_simple');
  }

  

  

  // ---------------------- Token ----------------------
  @override
  Future<void> saveAccessToken(UserToken token) async {
    await _tokenBox?.put(accessTokenKey, token);
    loggerInfo('Access token saved');
  }

  @override
  UserToken? getAccessToken() {
    return _tokenBox?.get(accessTokenKey);
  }

  @override
  Future<void> clearAccessToken() async {
    await _tokenBox?.delete(accessTokenKey);
    if (Hive.isBoxOpen('auth_simple')) {
      await Hive.box<String>('auth_simple').clear();
    } else {
      final box = await Hive.openBox<String>('auth_simple');
      await box.clear();
    }
    loggerInfo('Access token cleared');
  }

  // ---------------------- User ----------------------
  @override
  Future<void> cacheUserModel(Map<String, dynamic> user) async {
    await _userBox?.put(currentUserKey, jsonEncode(user));
    loggerInfo('User model cached');
  }

  @override
  Map<String, dynamic>? getCachedUserModel() {
    final raw = _userBox?.get(currentUserKey);
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      return decoded is Map<String, dynamic> ? decoded : null;
    } catch (e) {
      loggerWarn('Failed to decode cached user model: $e');
      return null;
    }
  }

  @override
  Future<void> updateCachedUserModel(Map<String, dynamic> user) async {
    final current = getCachedUserModel() ?? <String, dynamic>{};
    await cacheUserModel({...current, ...user});
  }

  @override
  Future<void> clearUserModel() async {
    await _userBox?.delete(currentUserKey);
    loggerInfo('User model cleared');
  }

  // ---------------------- Theme ----------------------
  @override
  Future<void> saveThemeMode(String themeMode) async {
    await _themeBox?.put(themeModeKey, themeMode);
    loggerInfo('Theme mode saved: $themeMode');
  }

  @override
  String? getThemeMode() {
    final theme = _themeBox?.get(themeModeKey);
    if (theme != null) {
      loggerInfo('Retrieved theme mode from cache: $theme');
    }
    return theme;
  }

  @override
  Future<void> clearThemeMode() async {
    await _themeBox?.delete(themeModeKey);
    loggerInfo('Theme mode cleared');
  }

  // ---------------------- Device ID 🔥 ----------------------
  Future<String> getDeviceId() async {
    String? deviceId = _deviceBox?.get(deviceIdKey);

    if (deviceId == null) {
      deviceId = const Uuid().v4();
      await _deviceBox?.put(deviceIdKey, deviceId);
      loggerInfo('New Device ID created: $deviceId');
    } else {
      loggerInfo('Existing Device ID: $deviceId');
    }

    return deviceId;
  }

  String getDeviceInfo() {
    return "Android"; // تقدر تطورها بعدين
  }

  // --------------- Lightweight auth helpers ---------------
  static const String _simpleTokenKey = 'simple_token';
  static const String _simpleUserIdKey = 'simple_user_id';
  static const String _simpleUserNameKey = 'simple_user_name';
  static const String _simpleUserPhoneKey = 'simple_user_phone';
  static const String _onboardingDoneKey = 'onboarding_done';

  Future<void> saveToken(String token) async {
    final box = await Hive.openBox<String>('auth_simple');
    await box.put(_simpleTokenKey, token);
  }

  String? getSimpleToken() {
    final box = Hive.isBoxOpen('auth_simple')
        ? Hive.box<String>('auth_simple')
        : null;
    return box?.get(_simpleTokenKey);
  }

  Future<void> saveUserId(int id) async {
    final box = await Hive.openBox<String>('auth_simple');
    await box.put(_simpleUserIdKey, id.toString());
  }

  Future<void> saveUserName(String name) async {
    final box = await Hive.openBox<String>('auth_simple');
    await box.put(_simpleUserNameKey, name);
  }

  Future<void> saveUserPhone(String phone) async {
    final box = await Hive.openBox<String>('auth_simple');
    await box.put(_simpleUserPhoneKey, phone);
  }

  // --------------- Permissions & role ---------------
  static const String _permissionsKey = 'user_permissions';
  static const String _roleKey = 'user_role';

  /// بتخزّن صلاحيات المستخدم ودوره بعد تسجيل الدخول.
  Future<void> savePermissions({
    required List<String> permissions,
    String? role,
  }) async {
    final box = await Hive.openBox<String>('auth_simple');
    await box.put(_permissionsKey, permissions.join(','));
    if (role != null) await box.put(_roleKey, role);
  }

  /// بترجع الصلاحيات المخزّنة، وليستة فاضية لو مفيش.
  List<String> getPermissions() {
    if (!Hive.isBoxOpen('auth_simple')) return const [];
    final raw = Hive.box<String>('auth_simple').get(_permissionsKey);
    if (raw == null || raw.isEmpty) return const [];
    return raw.split(',').where((e) => e.isNotEmpty).toList();
  }

  String? getRole() {
    if (!Hive.isBoxOpen('auth_simple')) return null;
    return Hive.box<String>('auth_simple').get(_roleKey);
  }

  bool get isLoggedIn {
    if (!Hive.isBoxOpen('auth_simple')) return false;
    final box = Hive.box<String>('auth_simple');
    final token = box.get(_simpleTokenKey);
    return token != null && token.isNotEmpty;
  }

  bool get isOnboardingDone {
    if (!Hive.isBoxOpen('auth_simple')) return false;
    final box = Hive.box<String>('auth_simple');
    return box.get(_onboardingDoneKey) == 'true';
  }

  Future<void> setOnboardingDone() async {
    final box = await Hive.openBox<String>('auth_simple');
    await box.put(_onboardingDoneKey, 'true');
  }

  // ------------------ Generic & Helper ---------------------
  static Future<Box<E>> openBox<E>(String boxName) async {
    if (Hive.isBoxOpen(boxName)) return Hive.box<E>(boxName);
    return await Hive.openBox<E>(boxName);
  }

  Future<void> clearAll() async {
    
    await _tokenBox?.clear();
    await _themeBox?.clear();
    await _deviceBox?.clear(); // 🔥 NEW
    loggerInfo('All local caches cleared');
  }
}
