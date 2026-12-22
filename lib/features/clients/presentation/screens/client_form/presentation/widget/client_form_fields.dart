import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/helpers/helpers.dart';
import '../../../../../../../core/theme/app_colors.dart';
import '../../../../../../../core/theme/app_text_theme.dart';
import '../../../../../../../core/widgets/widgets.dart';
import '../../../../shared/client_form_validators.dart';
import 'client_form_controllers.dart';
import 'client_form_field.dart';
import 'client_form_section.dart';

/// أقسام الفورم الثلاثة: الأساسية، التواصل، والعنوان التفصيلي.
class ClientFormFields extends StatelessWidget {
  const ClientFormFields({
    super.key,
    required this.controllers,
    required this.isEdit,
  });

  final ClientFormControllers controllers;

  /// في التعديل حقل كلمة المرور مش بيظهر (ليها شاشة لوحدها).
  final bool isEdit;

  @override
  Widget build(BuildContext context) {
    final c = controllers;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16.h,
      children: [
        ClientFormSection(
          title: 'clients.section_basic'.tr(),
          icon: Icons.person_outline,
          children: [
            ClientFormField(
              label: 'clients.full_name',
              controller: c.fullName,
              required: true,
              validator: ClientFormValidators.required,
              prefixIcon: Icons.badge_outlined,
            ),
            ClientFormField(
              label: 'clients.phone',
              controller: c.phoneNumber,
              required: true,
              validator: ClientFormValidators.phone,
              keyboardType: TextInputType.phone,
              inputFormatters: ClientFormField.phoneFormatters(),
              prefixIcon: Icons.phone_outlined,
            ),
            if (!isEdit) _PasswordField(controller: c.password),
            ClientFormField(
              label: 'clients.address',
              controller: c.address,
              required: true,
              validator: ClientFormValidators.required,
              keyboardType: TextInputType.streetAddress,
              prefixIcon: Icons.location_on_outlined,
              maxLines: 2,
            ),
          ],
        ),
        ClientFormSection(
          title: 'clients.section_contact'.tr(),
          icon: Icons.contact_phone_outlined,
          children: [
            ClientFormField(
              label: 'clients.whatsapp_number',
              controller: c.whatsappNumber,
              validator: ClientFormValidators.optionalPhone,
              keyboardType: TextInputType.phone,
              inputFormatters: ClientFormField.phoneFormatters(),
              prefixIcon: Icons.chat_outlined,
            ),
            ClientFormField(
              label: 'clients.email',
              controller: c.email,
              validator: ClientFormValidators.optionalEmail,
              keyboardType: TextInputType.emailAddress,
              prefixIcon: Icons.email_outlined,
            ),
            ClientFormField(
              label: 'clients.national_id',
              controller: c.nationalId,
              validator: ClientFormValidators.optionalNationalId,
              keyboardType: TextInputType.number,
              inputFormatters: ClientFormField.nationalIdFormatters(),
              prefixIcon: Icons.credit_card_outlined,
            ),
            ClientFormField(
              label: 'clients.client_code',
              controller: c.clientCode,
              prefixIcon: Icons.tag,
            ),
            ClientFormField(
              label: 'clients.occupation',
              controller: c.occupation,
              prefixIcon: Icons.work_outline,
            ),
          ],
        ),
        ClientFormSection(
          title: 'clients.section_address'.tr(),
          icon: Icons.home_work_outlined,
          children: [
            ClientFormField(
              label: 'clients.region',
              controller: c.region,
              prefixIcon: Icons.map_outlined,
            ),
            // عمارة / دور / شقة جنب بعض — قصيرة كفاية حتى على 320px.
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8.w,
              children: [
                Expanded(
                  child: ClientFormField(
                    label: 'clients.building',
                    controller: c.building,
                    inputFormatters: [EnglishDigitsInputFormatter()],
                  ),
                ),
                Expanded(
                  child: ClientFormField(
                    label: 'clients.floor',
                    controller: c.floor,
                    inputFormatters: [EnglishDigitsInputFormatter()],
                  ),
                ),
                Expanded(
                  child: ClientFormField(
                    label: 'clients.department',
                    controller: c.department,
                    inputFormatters: [EnglishDigitsInputFormatter()],
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

/// كلمة المرور — في الإضافة بس، بـ `PasswordTextFormField` الموجود في core.
class _PasswordField extends StatelessWidget {
  const _PasswordField({required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text.rich(
          TextSpan(
            text: 'clients.password'.tr(),
            children: const [
              TextSpan(text: ' *', style: TextStyle(color: AppColors.error)),
            ],
          ),
          style: AppTextTheme.caption.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 6.h),
        PasswordTextFormField(
          controller: controller,
          hintText: 'clients.password',
          validator: ClientFormValidators.password,
          borderColor: AppColors.border,
          borderRadius: 12.r,
        ),
      ],
    );
  }
}
