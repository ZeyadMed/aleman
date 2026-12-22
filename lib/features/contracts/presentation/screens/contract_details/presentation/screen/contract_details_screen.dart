import 'package:flutter/material.dart';

import '../../../../../../../core/widgets/common_widget/custom_app_bar.dart';
import '../../../../shared/contract_placeholder_view.dart';

/// تفاصيل العقد — **مؤقتة** لحد ما Prompt 2 يتنفّذ.
class ContractDetailsScreen extends StatelessWidget {
  const ContractDetailsScreen({super.key, required this.contractId});

  final int contractId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'contracts.details_title'),
      body: ContractPlaceholderView(reference: '#$contractId'),
    );
  }
}
