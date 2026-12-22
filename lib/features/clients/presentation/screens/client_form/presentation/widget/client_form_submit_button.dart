import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../core/enum/status.dart';
import '../../../../shared/client_submit_button.dart';
import '../logic/client_form_bloc.dart';

/// زرار الحفظ — بيتقفل ويعرض تحميل أثناء الرفع.
class ClientFormSubmitButton extends StatelessWidget {
  const ClientFormSubmitButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ClientFormBloc, ClientFormState>(
      buildWhen: (previous, current) => previous.status != current.status,
      builder: (context, state) => ClientSubmitButton(
        label: 'clients.save'.tr(),
        // بيفضل مقفول بعد النجاح لحد ما الشاشة تتقفل.
        loading:
            state.status == Status.loading || state.status == Status.success,
        onPressed: onPressed,
      ),
    );
  }
}
