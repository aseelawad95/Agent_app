import 'package:agent_app/features/auth/presentation/widgets/signup_body.dart';
import 'package:flutter/material.dart';


class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SignupBody()
      ),
    );
  }
}