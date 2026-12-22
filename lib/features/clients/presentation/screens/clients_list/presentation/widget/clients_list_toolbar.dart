import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/bloc/paginated_bloc/exports.dart';
import '../../../../../../../core/extensions/extensions.dart';
import '../../data/clients_list_model_request.dart';
import '../logic/clients_list_bloc.dart';
import '../../../../shared/client_search_bar.dart';
import 'clients_filter_chips.dart';

/// الجزء الثابت فوق الليستة: البحث وChips الفلترة.
class ClientsListToolbar extends StatelessWidget {
  const ClientsListToolbar({super.key, required this.searchController});

  final TextEditingController searchController;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<ClientsListBloc>();

    return Padding(
      padding: EdgeInsetsDirectional.only(
        start: context.contentHorizontalPadding(16.w),
        end: context.contentHorizontalPadding(16.w),
        top: 8.h,
        bottom: 12.h,
      ),
      child: Column(
        children: [
          ClientSearchBar(
            controller: searchController,
            onChanged: (value) => bloc.add(SearchClientsEvent(value)),
            onClear: () {
              searchController.clear();
              bloc.add(const SearchClientsEvent(''));
            },
          ),
          SizedBox(height: 10.h),
          // بيتبني من جديد بس لما العدّاد أو الفلتر يتغيّروا.
          BlocSelector<ClientsListBloc, BaseState<ClientsListResponse>,
              (int, bool)>(
            selector: (state) => (
              state.data?.overdueClientsCount ?? 0,
              bloc.params.onlyOverdue,
            ),
            builder: (context, selected) {
              final (overdueCount, onlyOverdue) = selected;
              return Align(
                alignment: AlignmentDirectional.centerStart,
                child: ClientsFilterChips(
                  onlyOverdue: onlyOverdue,
                  overdueCount: overdueCount,
                  onChanged: (value) =>
                      bloc.add(ToggleOverdueFilterEvent(value)),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
