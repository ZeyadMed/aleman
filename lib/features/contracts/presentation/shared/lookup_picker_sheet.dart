import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/enum/status.dart';
import '../../../../core/extensions/extensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_theme.dart';
import '../../../../core/widgets/widgets.dart';
import '../../models/lookup_models.dart';
import 'logic/contract_lookups_bloc.dart';

/// BottomSheet اختيار عنصر من lookup، فيه بحث وسحب للتحديث.
///
/// بترجع `null` لو المستخدم قفلها من غير اختيار، و`(value: null)` لو
/// اختار "بدون".
abstract final class LookupPickerSheet {
  const LookupPickerSheet._();

  static Future<({Lookup? value})?> show(
    BuildContext context, {
    required String title,
    required LookupType type,
    int? selectedId,
    bool allowNone = false,
    String? noneLabel,
  }) {
    final bloc = context.read<ContractLookupsBloc>();

    // لو القايمة دي فشلت قبل كده أو لسه متحمّلتش، نجرّب تاني.
    final loaded = bloc.state.data?.of(type).isNotEmpty ?? false;
    if (!loaded && bloc.state.status != Status.loading) {
      bloc.add(LoadContractLookupsEvent({type}));
    }

    return showModalBottomSheet<({Lookup? value})>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.bgPrimary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (_) => BlocProvider.value(
        value: bloc,
        child: _LookupPickerView(
          title: title,
          type: type,
          selectedId: selectedId,
          allowNone: allowNone,
          noneLabel: noneLabel,
        ),
      ),
    );
  }
}

class _LookupPickerView extends StatefulWidget {
  const _LookupPickerView({
    required this.title,
    required this.type,
    required this.selectedId,
    required this.allowNone,
    this.noneLabel,
  });

  final String title;
  final LookupType type;
  final int? selectedId;
  final bool allowNone;

  /// نص اختيار "بدون" — مترجم جاهز (الافتراضي `contracts.none`).
  final String? noneLabel;

  @override
  State<_LookupPickerView> createState() => _LookupPickerViewState();
}

class _LookupPickerViewState extends State<_LookupPickerView> {
  /// البحث بيظهر بس لو القايمة طويلة.
  static const int _searchThreshold = 8;

  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    final bloc = context.read<ContractLookupsBloc>()
      ..add(LoadContractLookupsEvent({widget.type}, refresh: true));
    await bloc.stream.firstWhere((s) => s.status != Status.loading);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: context.screenHeight * 0.75),
        child: BlocBuilder<ContractLookupsBloc, ContractLookupsState>(
          builder: (context, state) {
            final bloc = context.read<ContractLookupsBloc>();
            final all = state.data?.of(widget.type) ?? const <Lookup>[];
            final query = _query.trim().toLowerCase();
            final options = query.isEmpty
                ? all
                : all
                    .where((o) => o.name.toLowerCase().contains(query))
                    .toList();

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppSheetHeader(title: widget.title),
                if (all.length > _searchThreshold)
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(16.w, 0, 16.w, 8.h),
                    child: AppSearchBar(
                      controller: _searchController,
                      hintText: 'common.search'.tr(),
                      onChanged: (value) => setState(() => _query = value),
                      onClear: () {
                        _searchController.clear();
                        setState(() => _query = '');
                      },
                    ),
                  ),
                Flexible(
                  child: _buildBody(
                    state: state,
                    all: all,
                    options: options,
                    failed: bloc.failedTypes.contains(widget.type),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildBody({
    required ContractLookupsState state,
    required List<Lookup> all,
    required List<Lookup> options,
    required bool failed,
  }) {
    if (all.isEmpty) {
      if (state.status == Status.loading || state.status == Status.initial) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 40.h),
          child: const Center(child: CircularProgressIndicator.adaptive()),
        );
      }
      if (failed) {
        return AppErrorView(
          message: state.errorMessage ?? 'common.error'.tr(),
          onRetry: () => context
              .read<ContractLookupsBloc>()
              .add(LoadContractLookupsEvent({widget.type}, refresh: true)),
        );
      }
    }

    return RefreshIndicator(
      onRefresh: _refresh,
      child: ListView(
        shrinkWrap: true,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.only(bottom: 16.h),
        children: [
          if (widget.allowNone && _query.isEmpty)
            _OptionTile(
              title: widget.noneLabel ?? 'contracts.none'.tr(),
              selected: widget.selectedId == null,
              muted: true,
              onTap: () => Navigator.of(context).pop((value: null)),
            ),
          if (options.isEmpty)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 32.h),
              child: Text(
                'common.no_data'.tr(),
                textAlign: TextAlign.center,
                style: AppTextTheme.caption,
              ),
            ),
          for (final option in options)
            _OptionTile(
              title: option.name,
              subtitle: option is TreasuryLookup ? option.type.label : null,
              selected: option.id == widget.selectedId,
              onTap: () => Navigator.of(context).pop((value: option)),
            ),
        ],
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.title,
    required this.selected,
    required this.onTap,
    this.subtitle,
    this.muted = false,
  });

  final String title;
  final String? subtitle;
  final bool selected;
  final bool muted;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
      title: Text(
        title,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: AppTextTheme.body2.copyWith(
          color: muted ? AppColors.textSecondary : AppColors.textPrimary,
          fontWeight: selected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      subtitle: subtitle == null
          ? null
          : Text(subtitle!, maxLines: 1, style: AppTextTheme.caption),
      trailing: selected
          ? Icon(Icons.check_circle, size: 20.sp, color: AppColors.mainAppColor)
          : null,
    );
  }
}
