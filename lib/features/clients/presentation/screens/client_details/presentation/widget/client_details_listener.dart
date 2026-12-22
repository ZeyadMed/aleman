import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../../core/enum/status.dart';
import '../../../../../../../core/router/app_router.dart';
import '../../../../shared/client_snack.dart';
import '../logic/client_actions_bloc.dart';
import '../logic/client_details_bloc.dart';

/// الرسايل والتنقّل الناتجة عن أكشنز العميل وتحديث البيانات.
class ClientDetailsListener extends StatelessWidget {
  const ClientDetailsListener({super.key, required this.child});

  final Widget child;

  void _onAction(BuildContext context, ClientActionsState state) {
    final action = state.data;

    if (state.status == Status.failure) {
      // خطأ كلمة المرور بيتعرض جوه الـ sheet نفسها.
      if (action == ClientAction.changePassword) return;
      ClientSnack.error(context, state.errorMessage ?? 'common.error'.tr());
      return;
    }

    if (state.status != Status.success) return;

    switch (action) {
      case ClientAction.toggleActive:
        final isActive = state.metadata['isActive'] == true;
        ClientSnack.success(
          context,
          (isActive ? 'clients.activated' : 'clients.deactivated').tr(),
        );

      case ClientAction.changePassword:
        ClientSnack.success(context, 'clients.password_changed'.tr());

      case ClientAction.delete:
        ClientSnack.success(context, 'clients.deleted_success'.tr());
        // الليستة بتشيل العميل لوحدها عن طريق ClientsChangeNotifier.
        if (context.canPop()) {
          context.pop();
        } else {
          context.go(AppRouter.clients);
        }

      case null:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<ClientActionsBloc, ClientActionsState>(
          listenWhen: (previous, current) =>
              previous.status != current.status,
          listener: _onAction,
        ),
        // التحديث بالسحب فشل والبيانات القديمة لسه ظاهرة.
        BlocListener<ClientDetailsBloc, ClientDetailsState>(
          listenWhen: (previous, current) =>
              previous.status != current.status &&
              current.status == Status.failure &&
              current.data != null,
          listener: (context, state) => ClientSnack.error(
            context,
            state.errorMessage ?? 'common.error'.tr(),
          ),
        ),
      ],
      child: child,
    );
  }
}
