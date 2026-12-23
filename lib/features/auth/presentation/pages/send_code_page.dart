import 'package:agent_app/features/auth/presentation/pages/login_page.dart';
import 'package:agent_app/features/auth/presentation/widgets/send_code_body.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


class SendCodePage extends StatelessWidget {
  const SendCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(onPressed: () {
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginPage()));
        }, icon: Icon(CupertinoIcons.arrow_left)),
      ),
      body: SafeArea(child: SendCodeBody()),
    );

  }
}