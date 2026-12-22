import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../../../core/helpers/helpers.dart';
import '../../../../../../../core/theme/app_colors.dart';
import '../../../../../../../core/widgets/widgets.dart';
import '../../../../../models/contract_details_model.dart';

/// تأكيد إلغاء العقد — الرسالة بتقول إيه اللي هيحصل بالظبط: البضاعة
/// بترجع للمخزن (لو العقد من المخزن) والمقدم بيترد (لو فيه مقدم).
abstract final class CancelContractDialog {
  const CancelContractDialog._();

  static Future<bool> show(
    BuildContext context, {
    required ContractDetails details,
  }) {
    final contract = details.contract;
    final fromWarehouse = !contract.isDirectContract;
    final refund = contract.downPayment > 0;
    final amount = AppFormat.money(contract.downPayment);

    final body = switch ((fromWarehouse, refund)) {
      (true, true) => 'contracts.cancel_body_goods_refund'
          .tr(namedArgs: {'amount': amount}),
      (true, false) => 'contracts.cancel_body_goods'.tr(),
      (false, true) =>
        'contracts.cancel_body_refund'.tr(namedArgs: {'amount': amount}),
      (false, false) => 'contracts.cancel_body'.tr(),
    };

    return AppConfirmDialog.show(
      context,
      title: 'contracts.cancel_title'.tr(),
      message: body,
      confirmLabel: 'contracts.cancel_contract'.tr(),
      color: AppColors.warning,
    );
  }
}

/// تأكيد الحذف النهائي للعقد الملغي.
abstract final class DeleteContractDialog {
  const DeleteContractDialog._();

  static Future<bool> show(
    BuildContext context, {
    required ContractDetails details,
  }) {
    final hasInvoice = details.supplierInvoice != null;

    return AppConfirmDialog.show(
      context,
      title: 'contracts.delete_title'.tr(),
      message: [
        'contracts.delete_body'.tr(),
        if (hasInvoice) 'contracts.delete_body_invoice'.tr(),
      ].join('\n'),
      confirmLabel: 'common.delete'.tr(),
      color: AppColors.error,
    );
  }
}
