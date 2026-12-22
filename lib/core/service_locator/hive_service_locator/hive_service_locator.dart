import 'package:aleman/core/local_storage/local_storage.dart';
import 'package:get_it/get_it.dart';

class HiveServiceLocator {
  static Future<void> execute({required GetIt getIt}) async {
    getIt.registerLazySingleton<HiveServiceImpl>(() => HiveServiceImpl.instance);
    getIt.registerLazySingleton<ITokenCache>(() => getIt<HiveServiceImpl>());
    getIt.registerLazySingleton<IThemeCache>(() => getIt<HiveServiceImpl>());
  }
}
