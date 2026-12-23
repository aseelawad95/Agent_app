import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class ResendCountdown extends StatefulWidget {
  const ResendCountdown({super.key, required this.onResend});
  final VoidCallback onResend;

  @override
  State<ResendCountdown> createState() => _ResendCountdownState();
}

class _ResendCountdownState extends State<ResendCountdown> {
  int _seconds = 60;

  @override
  void initState() {
    super.initState();
    _tick();
  }

  void _tick() {
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      if (_seconds > 0) {
        setState(() => _seconds--);
        _tick();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final canResend = _seconds == 0;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomText(text: "Didn't receive the code? ", color: AppColors.textColor, fontSize: 13),
        GestureDetector(
          onTap: canResend
              ? () {
                  widget.onResend();
                  setState(() => _seconds = 60);
                  _tick();
                }
              : null,
          child: CustomText(
            text: canResend ? 'Resend' : 'Resend in ${_seconds}s',
            color: canResend ? AppColors.primaryColor : AppColors.textColor.withValues(alpha: 0.5),
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}