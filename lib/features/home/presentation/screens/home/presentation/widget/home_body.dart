import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/enum/status.dart';
import '../../../../../../../core/extensions/extensions.dart';
import '../logic/home_blocs.dart';
import 'home_due_section.dart';
import 'home_kpi_section.dart';
import 'home_profits_chart.dart';
import 'home_top_clients_section.dart';

/// الأقسام كلها في `CustomScrollView` واحد، والسحب للتحديث بيحدّث الأربعة.
class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  /// بيستنى لحد ما كل الأقسام تخلص عشان مؤشر السحب يختفي في الوقت الصح.
  Future<void> _refresh(BuildContext context) async {
    final List<HomeSectionBloc<Object?>> blocs = [
      context.read<HomeSummaryBloc>(),
      context.read<HomeProfitsChartBloc>(),
      context.read<HomeTopClientsBloc>(),
      context.read<HomeDueInstallmentsBloc>(),
    ];

    final done = [
      for (final bloc in blocs)
        bloc.stream.firstWhere((s) => s.status != Status.loading),
    ];
    for (final bloc in blocs) {
      bloc.add(const LoadHomeSectionEvent(reset: false));
    }
    await Future.wait(done);
  }

  @override
  Widget build(BuildContext context) {
    final horizontal = context.contentHorizontalPadding(16.w);

    return RefreshIndicator(
      onRefresh: () => _refresh(context),
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: EdgeInsetsDirectional.fromSTEB(
              horizontal,
              8.h,
              horizontal,
              24.h,
            ),
            sliver: const SliverMainAxisGroup(
              slivers: [
                HomeKpiSection(),
                SliverToBoxAdapter(child: HomeProfitsChartSection()),
                SliverToBoxAdapter(child: HomeTopClientsSection()),
                SliverToBoxAdapter(child: HomeDueSection()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
