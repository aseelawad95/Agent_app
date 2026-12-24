import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:flutter/material.dart';

class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.color,
    this.backgroundColor,
  });

  final IconData icon;
  final VoidCallback onTap;
  final Color? color; 
  final Color? backgroundColor; 

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Container(
        width: context.w(38),
        height: context.w(38),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: backgroundColor ?? Colors.black.withValues(alpha: 0.35),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: context.w(19)),
      ),
    );
  }
}