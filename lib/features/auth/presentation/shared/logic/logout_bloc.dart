import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/bloc/paginated_bloc/exports.dart';
import '../../../../../core/enum/status.dart';
import '../../../../../core/session/session_manager.dart';
import '../../../data/auth_data_source.dart';
import 'logout_event.dart';

export 'logout_event.dart';

/// تسجيل الخروج: بيلغي الـ refresh token على السيرفر، وبعدين بيمسح الجلسة.
///
/// الجلسة بتتمسح محلياً **حتى لو** الطلب فشل (مفيش نت مثلاً) — المستخدم
/// طلب يخرج. جلسة الـ impersonation ملهاش refresh token فمفيش طلب.
/// التنقّل لشاشة الدخول في الـ listener.
class LogoutBloc extends Bloc<LogoutEvent, BaseState<void>> {
  final AuthDataSource _dataSource;
  final SessionManager _sessions;

  LogoutBloc(this._dataSource, this._sessions) : super(const BaseState()) {
    on<LogoutEvent>(_onLogout, transformer: droppable());
  }

  Future<void> _onLogout(
    LogoutEvent event,
    Emitter<BaseState<void>> emit,
  ) async {
    emit(state.copyWith(status: Status.loading));

    final refreshToken = _sessions.current?.refreshToken ?? '';
    if (refreshToken.isNotEmpty) {
      await _dataSource.logout(refreshToken: refreshToken);
    }
    await _sessions.clear();

    emit(const BaseState(status: Status.success));
  }
}
