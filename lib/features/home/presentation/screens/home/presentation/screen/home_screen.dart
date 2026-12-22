import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../core/permissions/permissions.dart';
import '../../../../../../../core/service_locator/init/init.dart';
import '../../../../../../../core/widgets/common_widget/custom_app_bar.dart';
import '../../../../../../../core/widgets/widgets.dart';
import '../../../../shared/drawer/app_drawer_shell.dart';
import '../logic/home_blocs.dart';
import '../widget/home_app_bar.dart';
import '../widget/home_body.dart';
import '../widget/home_listener.dart';

/// الشاشة الرئيسية — محتاجة `Dashboard.View`.
///
/// أربع أقسام، كل قسم بـ bloc مستقل بيتحمّل بالتوازي أول ما الشاشة تفتح.
/// فحص التوازن شاشة منفصلة بتتفتح من الـ AppBar (تقيلة على السيرفر).
/// التنقّل لباقي الموديولات من الـ drawer ([AppDrawerShell]).
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (!getIt<PermissionsService>().canViewDashboard) {
      return const Scaffold(
        appBar: CustomAppBar(title: 'home.title'),
        body: NoPermissionView(),
      );
    }

    // `lazy: false`: الأقسام اللي تحت (برّه الشاشة) لازم تبدأ تحميل مع
    // الباقي بالتوازي، مش لما المستخدم يوصلها بالـ scroll.
    return MultiBlocProvider(
      providers: [
        BlocProvider<HomeSummaryBloc>(
          lazy: false,
          create: (_) =>
              getIt<HomeSummaryBloc>()..add(const LoadHomeSectionEvent()),
        ),
        BlocProvider<HomeProfitsChartBloc>(
          lazy: false,
          create: (_) =>
              getIt<HomeProfitsChartBloc>()..add(const LoadHomeSectionEvent()),
        ),
        BlocProvider<HomeTopClientsBloc>(
          lazy: false,
          create: (_) =>
              getIt<HomeTopClientsBloc>()..add(const LoadHomeSectionEvent()),
        ),
        BlocProvider<HomeDueInstallmentsBloc>(
          lazy: false,
          create: (_) => getIt<HomeDueInstallmentsBloc>()
            ..add(const LoadHomeSectionEvent()),
        ),
      ],
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return const AppDrawerShell(
      child: HomeListener(
        child: Scaffold(appBar: HomeAppBar(), body: HomeBody()),
      ),
    );
  }
}
