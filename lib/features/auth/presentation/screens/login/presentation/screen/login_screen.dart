import 'package:aleman/core/service_locator/init/init.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../logic/login_bloc.dart';
import '../widget/login_header.dart';
import '../widget/login_info_banner.dart';
import '../widget/login_listener.dart';
import '../widget/login_submit_button.dart';
import '../widget/phone_text_field.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<LoginBloc>(
      create: (_) => getIt<LoginBloc>(),
      child: const _LoginView(),
    );
  }
}

class _LoginView extends StatefulWidget {
  const _LoginView();

  @override
  State<_LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<_LoginView> {
  final _phoneCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _phoneCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<LoginBloc>().add(
          LoginEvent(phoneNumber: _phoneCtrl.text.trim()),
        );
  }

  @override
  Widget build(BuildContext context) {
    return LoginListener(
      phone: () => _phoneCtrl.text.trim(),
      child: Scaffold(
        body: Column(
          children: [
            const LoginHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(22.w),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      SizedBox(height: 8.h),
                      const LoginInfoBanner(),
                      SizedBox(height: 20.h),
                      PhoneTextField(controller: _phoneCtrl),
                      SizedBox(height: 24.h),
                      LoginSubmitButton(onPressed: _submit),
                      SizedBox(height: 20.h),
                      //const LoginFooter(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
