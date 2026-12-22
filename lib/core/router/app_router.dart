import 'package:aleman/features/auth/presentation/screens/login/presentation/screen/login_screen.dart';
import 'package:aleman/features/clients/models/client_details_model.dart';
import 'package:aleman/features/clients/presentation/screens/blacklist/presentation/screen/blacklist_screen.dart';
import 'package:aleman/features/clients/presentation/screens/client_details/presentation/screen/client_details_screen.dart';
import 'package:aleman/features/clients/presentation/screens/client_form/presentation/screen/client_form_screen.dart';
import 'package:aleman/features/clients/presentation/screens/clients_list/presentation/screen/clients_list_screen.dart';
import 'package:aleman/features/contracts/presentation/screens/contract_details/presentation/screen/contract_details_screen.dart';
import 'package:aleman/features/contracts/presentation/screens/contract_form/presentation/screen/contract_form_screen.dart';
import 'package:aleman/features/splash/splash_screen.dart';
import 'package:aleman/main.dart';
import 'package:go_router/go_router.dart';


abstract class AppRouter {
  // ─── Routes ──────────────────────────────────────────────────
  static const String splash = '/';
  static const String initialRoot = home;
  static const String login = '/login';
  static const String otp = '/otp';

  static const String home = '/home';
  static const String orders = '/orders';
  static const String orderDetail = '/orders/:id';
  static const String deliverySuccess = '/orders/delivery-success';

  static const String invoices = '/invoices';
  static const String newInvoice = '/invoices/new';
  static const String invoiceSuccess = '/invoices/success';
  static const String invoiceDetail = '/invoices/:id';

  static const String chat = '/chat';
  static const String statement = '/statement';
  static const String notifications = '/notifications';
  static const String profile = '/profile';
  static const String settings = '/settings';

  // ─── Clients ─────────────────────────────────────────────────
  static const String clients = '/clients';
  static const String clientsBlacklist = '/clients/blacklist';
  static const String clientCreate = '/clients/new';
  static const String clientDetails = '/clients/:id';
  static const String clientEdit = '/clients/:id/edit';

  static String clientDetailsPath(int id) => '/clients/$id';

  /// ابعت `ClientDetails` في `extra` — الفورم محتاج كل القيم الحالية.
  static String clientEditPath(int id) => '/clients/$id/edit';

  // ─── Contracts (الشاشات الحقيقية في Prompt 2) ─────────────────
  static const String contractCreate = '/contracts/new';
  static const String contractDetails = '/contracts/:id';

  static String contractDetailsPath(int id) => '/contracts/$id';

  /// [clientId] بيتحدد مسبقاً في فورم العقد.
  static String contractCreatePath({int? clientId}) => Uri(
        path: contractCreate,
        queryParameters: {if (clientId != null) 'clientId': '$clientId'},
      ).toString();

  /// بيقرا `:id` كرقم، و`null` لو مش رقم صحيح.
  static int? _idParam(GoRouterState state) =>
      int.tryParse(state.pathParameters['id'] ?? '');

  // ─── Router
  static final GoRouter router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: splash,
    routes: [
      GoRoute(
        path: splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: login,
        builder: (context, state) => const LoginScreen(),
      ),

      // ─── Clients ───────────────────────────────────────────
      // المسارات الثابتة قبل `:id` — go_router بياخد أول مسار مطابق.
      GoRoute(
        path: clients,
        builder: (context, state) => const ClientsListScreen(),
      ),
      GoRoute(
        path: clientsBlacklist,
        builder: (context, state) => const BlacklistScreen(),
      ),
      GoRoute(
        path: clientCreate,
        builder: (context, state) => const ClientFormScreen(),
      ),
      GoRoute(
        path: clientDetails,
        redirect: (context, state) => _idParam(state) == null ? clients : null,
        builder: (context, state) =>
            ClientDetailsScreen(clientId: _idParam(state)!),
      ),
      GoRoute(
        path: clientEdit,
        redirect: (context, state) => _idParam(state) == null ? clients : null,
        builder: (context, state) => ClientFormScreen(
          clientId: _idParam(state)!,
          initial: state.extra is ClientDetails
              ? state.extra as ClientDetails
              : null,
        ),
      ),

      // ─── Contracts (مؤقت) ──────────────────────────────────
      GoRoute(
        path: contractCreate,
        builder: (context, state) => ContractFormScreen(
          clientId: int.tryParse(state.uri.queryParameters['clientId'] ?? ''),
        ),
      ),
      GoRoute(
        path: contractDetails,
        redirect: (context, state) => _idParam(state) == null ? clients : null,
        builder: (context, state) =>
            ContractDetailsScreen(contractId: _idParam(state)!),
      ),
    ],
  );
}
