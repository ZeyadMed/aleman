import 'dart:async';

import 'package:aleman/features/auth/presentation/screens/login/data/login_model_request.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:aleman/core/bloc/paginated_bloc/exports.dart';
import 'package:aleman/core/enum/status.dart';

import '../../data/login_data_source.dart';
import 'login_event.dart';

export 'login_event.dart';

class LoginBloc extends Bloc<LoginEvent, BaseState<RequestOtpResponse>> {
  final LoginDataSource _loginDataSource;

  LoginBloc(this._loginDataSource) : super(const BaseState()) {
    on<LoginEvent>(_onLogin);
  }

  FutureOr<void> _onLogin(
    LoginEvent event,
    Emitter<BaseState<RequestOtpResponse>> emit,
  ) async {
    emit(state.copyWith(status: Status.loading));

    final result = await _loginDataSource.login(phoneNumber: event.phoneNumber);

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: Status.failure,
          failure: failure,
          errorMessage: failure.message,
        ),
      ),
      (data) => emit(
        state.copyWith(
          status: Status.success,
          data: data,
          metadata: {'phone': event.phoneNumber},
        ),
      ),
    );
  }
}
