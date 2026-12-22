import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../../../core/helpers/helpers.dart';
import '../../../../../../../core/widgets/common_widget/custom_app_bar.dart';
import '../../../../shared/contract_placeholder_view.dart';

/// تحصيل قسط — **مؤقتة** لحد ما Prompt 3 (التحصيل) يتنفّذ.
///
/// [amount] بييجي متعبّي من "القسط القادم" في تفاصيل العقد.
class ContractCollectScreen extends StatelessWidget {
  const ContractCollectScreen({
    super.key,
    required this.contractId,
    this.amount,
  });

  final int contractId;
  final num? amount;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'contracts.collect_title'),
      body: ContractPlaceholderView(
        reference: [
          'contracts.contract_no'.tr(namedArgs: {'id': '$contractId'}),
          if (amount != null) AppFormat.money(amount),
        ].join(' · '),
      ),
    );
  }
}
