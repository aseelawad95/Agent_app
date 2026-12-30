import 'package:agent_app/common/button/button_cubit.dart';
import 'package:agent_app/common/widgets/basic_app_button.dart';
import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/common/widgets/custom_textfield.dart';
import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:agent_app/features/auth/data/models/login_model.dart';
import 'package:agent_app/features/auth/domain/usecase/google_login.dart';
import 'package:agent_app/features/auth/domain/usecase/login.dart';
import 'package:agent_app/features/auth/presentation/pages/send_code_page.dart';
import 'package:agent_app/features/auth/presentation/pages/signup_page.dart';
import 'package:agent_app/features/auth/presentation/widgets/custom_toggle_tab.dart';
import 'package:agent_app/features/home/presentation/pages/root.dart';
import 'package:agent_app/service_locator.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginBody extends StatefulWidget {
  const LoginBody({super.key});

  @override
  State<LoginBody> createState() => _LoginBodyState();
}

class _LoginBodyState extends State<LoginBody> {
  final _emailController = TextEditingController();
  final _passController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passController.dispose();
    super.dispose();
  }

  void _onTabChanged(int index) {
    if (index != 1) return;
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => const SignUpPage(),
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
      ),
    );
  }

  void _onStateChanged(BuildContext context, ButtonState state) {
    if (state is ButtonSuccessState) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const Root()),
      );
    } else if (state is ButtonFailureState && state.errorMessage.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(state.errorMessage)),
      );
    }
  }

  void _login(BuildContext context) {
    context.read<ButtonCubit>().excute(
          usecase: sl<LoginUseCase>(),
          params: LoginModel(
            email: _emailController.text.trim(),
            password: _passController.text,
          ),
        );
  }

  void _loginWithGoogle(BuildContext context) {
    context.read<ButtonCubit>().excute(
          usecase: sl<GoogleLoginUseCase>(),
          params: null,
        );
  }

  void _forgotPassword() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => SendCodePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          children: [
            _header(context),
            SizedBox(height: context.h(25)),
            CustomToggleTabs(
              onChanged: _onTabChanged,
              initialIndex: 0,
              firstText: 'LOGIN',
              secondText: 'CREATE ACCOUNT',
            ),
            SizedBox(height: context.h(40)),
            _emailField(),
            SizedBox(height: context.h(16)),
            _passwordField(),
            SizedBox(height: context.h(20)),
            _buttons(context),
          ],
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 64,
          height: 64,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: AppColors.primaryColor,
          ),
          child: Image.asset(
            'assets/splash/splashHome.png',
            color: AppColors.secondaryColor,
            width: 30,
            height: 25,
          ),
        ),
        SizedBox(height: context.h(16)),
        CustomText(
          text: 'Welcome to Excellence',
          color: AppColors.primaryColor,
          fontWeight: FontWeight.bold,
          fontSize: 25,
        ),
        SizedBox(height: context.h(8)),
        CustomText(
          text: 'Manage your global real estate portfolio',
          color: AppColors.textColor,
        ),
      ],
    );
  }

  Widget _label(String text) {
    return CustomText(
      text: text,
      color: AppColors.textColor,
      fontWeight: FontWeight.w500,
      fontSize: 13,
    );
  }

  Widget _emailField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label('EMAIL ADDRESS'),
        CustomTextField(
          height: 49,
          width: 350,
          isPassword: false,
          controller: _emailController,
          icon: CupertinoIcons.mail,
        ),
      ],
    );
  }

  Widget _passwordField() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 19),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _label('PASSWORD'),
              GestureDetector(
                onTap: _forgotPassword,
                child: CustomText(
                  text: 'Forgot?',
                  color: AppColors.textAmber,
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
        CustomTextField(
          height: 49,
          width: 350,
          isPassword: true,
          controller: _passController,
          icon: CupertinoIcons.lock,
        ),
      ],
    );
  }

  Widget _buttons(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          _withButtonCubit(
            (context) => BasicAppButton(
              width: 340,
              height: 49,
              title: 'Login',
              onPressed: () => _login(context),
            ),
          ),
          SizedBox(height: context.h(12)),
          // _withButtonCubit(
          //   (context) => BasicAppButton(
          //     width: 340,
          //     height: 49,
          //     title: 'Continue with Google',
          //     icon: Icons.g_mobiledata,
          //     iconFirst: true,
          //     backgroundColor: Colors.white,
          //     borderColor: AppColors.primaryColor,
          //     onPressed: () => _loginWithGoogle(context),
          //   ),
          // ),
        ],
      ),
    );
  }

  Widget _withButtonCubit(WidgetBuilder builder) {
    return BlocProvider(
      create: (_) => ButtonCubit(),
      child: BlocListener<ButtonCubit, ButtonState>(
        listener: _onStateChanged,
        child: Builder(builder: builder),
      ),
    );
  }
}