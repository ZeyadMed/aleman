import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../../core/router/app_router.dart';
import '../../../../../../../core/theme/app_colors.dart';
import '../../../../../../../core/theme/app_text_theme.dart';

/// "عقد جديد" — بيفتح فورم العقد والعميل محدد فيه مسبقاً.
class NewContractFab extends StatelessWidget {
  const NewContractFab({super.key, required this.clientId});

  final int clientId;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      heroTag: 'client-new-contract-fab',
      onPressed: () =>
          context.push(AppRouter.contractCreatePath(clientId: clientId)),
      backgroundColor: AppColors.mainAppColor,
      icon: Icon(Icons.note_add_outlined, size: 20.sp, color: Colors.white),
      label: Text('clients.new_contract'.tr(), style: AppTextTheme.buttonSmall),
    );
  }
}
