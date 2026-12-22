// `easy_localization` بتصدّر `TextDirection` بتاعة intl، وإحنا عايزين
// بتاعة Flutter، فبنخفيها من هنا.
import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/extensions/extensions.dart';
import '../../../../../../../core/helpers/helpers.dart';
import '../../../../../../../core/theme/app_colors.dart';
import '../../../../../../../core/theme/app_text_theme.dart';
import '../../../../../models/client_details_model.dart';
import 'client_statement_card.dart';

/// تبويب "البيانات": كشف الحساب المختصر وكل حقول العميل.
///
/// بيرجع sliver لأنه جزء من `CustomScrollView` الشاشة.
class ClientInfoTab extends StatelessWidget {
  const ClientInfoTab({super.key, required this.client});

  final ClientDetails client;

  @override
  Widget build(BuildContext context) {
    final horizontal = context.contentHorizontalPadding(16.w);

    final address = client.detailedAddress(
      buildingLabel: 'clients.building'.tr(),
      floorLabel: 'clients.floor'.tr(),
      departmentLabel: 'clients.department'.tr(),
    );

    // أي حقل قيمته null بيتخفي.
    final rows = <_InfoRowData>[
      if (client.clientCode != null)
        _InfoRowData(Icons.tag, 'clients.client_code'.tr(), client.clientCode!,
            isLtr: true),
      _InfoRowData(Icons.phone_outlined, 'clients.phone'.tr(),
          client.phoneNumber,
          isLtr: true),
      if (client.whatsappNumber != null)
        _InfoRowData(Icons.chat_outlined, 'clients.whatsapp_number'.tr(),
            client.whatsappNumber!,
            isLtr: true),
      if (client.email != null)
        _InfoRowData(Icons.email_outlined, 'clients.email'.tr(), client.email!,
            isLtr: true),
      if (client.nationalId != null)
        _InfoRowData(Icons.badge_outlined, 'clients.national_id'.tr(),
            client.nationalId!,
            isLtr: true),
      if (client.occupation != null)
        _InfoRowData(Icons.work_outline, 'clients.occupation'.tr(),
            client.occupation!),
      if (address.isNotEmpty)
        _InfoRowData(
            Icons.location_on_outlined, 'clients.address'.tr(), address),
      if (client.createdAt != null)
        _InfoRowData(Icons.event_outlined, 'clients.created_at'.tr(),
            AppFormat.date(client.createdAt)),
    ];

    return SliverPadding(
      padding: EdgeInsetsDirectional.fromSTEB(horizontal, 16.h, horizontal, 0),
      sliver: SliverList.list(
        children: [
          ClientStatementCard(clientId: client.id),
          SizedBox(height: 12.h),
          Container(
            decoration: BoxDecoration(
              color: AppColors.bgSecondary,
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              children: [
                for (var i = 0; i < rows.length; i++) ...[
                  _InfoRow(data: rows[i]),
                  if (i < rows.length - 1)
                    Divider(height: 1, indent: 14.w, endIndent: 14.w),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRowData {
  const _InfoRowData(this.icon, this.label, this.value, {this.isLtr = false});

  final IconData icon;
  final String label;
  final String value;

  /// الأرقام والإيميل بتتقري من الشمال لليمين.
  final bool isLtr;
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.data});

  final _InfoRowData data;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(data.icon, size: 18.sp, color: AppColors.textHint),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data.label, style: AppTextTheme.caption),
                SizedBox(height: 2.h),
                // `SelectableText` عشان الرقم القومي والإيميل يتنسخوا.
                SelectableText(
                  data.value,
                  textDirection: data.isLtr ? TextDirection.ltr : null,
                  style: AppTextTheme.body2.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
