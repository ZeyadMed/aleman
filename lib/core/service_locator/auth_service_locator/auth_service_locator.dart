
import 'package:aleman/features/auth/presentation/screens/login/data/login_data_source.dart';
import 'package:aleman/features/auth/presentation/screens/login/presentation/logic/login_bloc.dart';
import 'package:get_it/get_it.dart';

class AuthServiceLocator {
  static Future<void> execute({required GetIt getIt}) async {
    // ─── Login (request-otp) ──────────────────────────────────
    getIt.registerLazySingleton<LoginDataSource>(
      () => LoginDataSourceImpl(getIt()),
    );
    getIt.registerFactory<LoginBloc>(() => LoginBloc(getIt()));

  }
}
