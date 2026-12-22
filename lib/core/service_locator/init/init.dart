
import 'package:get_it/get_it.dart';

import '../clients_service_locator/clients_service_locator.dart';
import '../contracts_service_locator/contracts_service_locator.dart';
import '../service_locator.dart';
import '../theme_service_locator/theme_service_locator.dart';

final GetIt getIt = GetIt.instance;

abstract interface class DI {
  static Future<void> execute() async {
    // await AuthServiceLocator.execute(getIt: getIt);
    await SharedServiceLocator.execute(getIt: getIt);
    // await HiveServiceLocator.execute(getIt: getIt);
    await ThemeServiceLocator.execute(getIt: getIt);
    await ClientsServiceLocator.execute(getIt: getIt);
    await ContractsServiceLocator.execute(getIt: getIt);
  }
}
