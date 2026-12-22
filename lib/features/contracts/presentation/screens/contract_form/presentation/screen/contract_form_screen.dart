import 'package:flutter/material.dart';

import '../../../../../../../core/widgets/common_widget/custom_app_bar.dart';
import '../../../../shared/contract_placeholder_view.dart';

/// فورم العقد — **مؤقت** لحد ما Prompt 2 يتنفّذ.
///
/// [clientId] بييجي من "عقد جديد" في تفاصيل العميل، والعميل لازم يبقى
/// محدد في الفورم مسبقاً.
class ContractFormScreen extends StatelessWidget {
  const ContractFormScreen({super.key, this.clientId});

  final int? clientId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'contracts.form_title'),
      body: ContractPlaceholderView(
        reference: clientId == null ? '' : 'clientId: $clientId',
      ),
    );
  }
}
