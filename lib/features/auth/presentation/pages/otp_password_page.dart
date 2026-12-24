import 'package:agent_app/features/auth/presentation/pages/send_code_page.dart';
import 'package:agent_app/features/auth/presentation/widgets/otp_password_body.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


class OTPPasswordPage extends StatelessWidget {
  const OTPPasswordPage({super.key, required this.email});
  final String email;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(onPressed: () {
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => SendCodePage()));
        }, icon: Icon(CupertinoIcons.arrow_left)),
      ),
      body: OTPasswordBody(),
    );
  }
}