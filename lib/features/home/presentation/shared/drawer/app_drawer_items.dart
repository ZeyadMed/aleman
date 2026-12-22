import 'package:flutter/material.dart';

import '../../../../../core/permissions/permissions.dart';
import '../../../../../core/router/app_router.dart';

/// عنصر في المنيو.
class AppDrawerItem {
  const AppDrawerItem({
    required this.icon,
    required this.labelKey,
    required this.route,
  });

  final IconData icon;

  /// مفتاح ترجمة.
  final String labelKey;
  final String route;

  /// العناصر اللي المستخدم الحالي يقدر يفتحها، بالترتيب.
  static List<AppDrawerItem> visibleFor(PermissionsService p) => [
        const AppDrawerItem(
          icon: Icons.dashboard_outlined,
          labelKey: 'drawer.home',
          route: AppRouter.home,
        ),
        if (p.canViewClients)
          const AppDrawerItem(
            icon: Icons.people_alt_outlined,
            labelKey: 'drawer.clients',
            route: AppRouter.clients,
          ),
        if (p.canViewContracts)
          const AppDrawerItem(
            icon: Icons.receipt_long_outlined,
            labelKey: 'drawer.contracts',
            route: AppRouter.contracts,
          ),
        if (p.canViewDashboard)
          const AppDrawerItem(
            icon: Icons.event_note_outlined,
            labelKey: 'drawer.due_installments',
            route: AppRouter.dueInstallments,
          ),
        if (p.canViewClientOrders)
          const AppDrawerItem(
            icon: Icons.shopping_bag_outlined,
            labelKey: 'drawer.client_orders',
            route: AppRouter.clientOrders,
          ),
        if (p.canViewBlacklist)
          const AppDrawerItem(
            icon: Icons.gpp_maybe_outlined,
            labelKey: 'drawer.blacklist',
            route: AppRouter.clientsBlacklist,
          ),
        if (p.canViewBalanceCheck)
          const AppDrawerItem(
            icon: Icons.balance_outlined,
            labelKey: 'drawer.balance_check',
            route: AppRouter.balanceCheck,
          ),
      ];
}
