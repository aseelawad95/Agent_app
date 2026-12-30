import 'package:agent_app/common/button/button_cubit.dart';
import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BasicAppButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String title;
  final double? height;
  final double? width;
  final IconData? icon;
  final bool iconFirst;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? borderColor;

  const BasicAppButton({
    required this.onPressed,
    this.title = '',
    this.height,
    this.width,
    this.icon,
    this.iconFirst = false,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ButtonCubit, ButtonState>(
      builder: (context, state) {
        if (state is ButtonLoadingState) {
          return _loading(context);
        }
        return _initial(context);
      },
    );
  }

  Size _size(BuildContext context) => Size(
        width ?? MediaQuery.of(context).size.width,
        height ?? 60,
      );

  Widget _loading(BuildContext context) {
    return ElevatedButton(
      onPressed: null,
      style: ElevatedButton.styleFrom(
        disabledBackgroundColor: Colors.grey,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        minimumSize: _size(context),
      ),
      child: const CircularProgressIndicator(color: Colors.white),
    );
  }

  Widget _initial(BuildContext context) {
    final color = foregroundColor ?? AppColors.primaryColor;
    final iconWidget = icon == null ? null : Icon(icon, color: color);

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor ?? AppColors.secondaryColor,
        side: borderColor == null ? null : BorderSide(color: borderColor!),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        minimumSize: _size(context),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (iconWidget != null && iconFirst) ...[
            iconWidget,
            const SizedBox(width: 5),
          ],
          CustomText(
            text: title,
            color: color,
            fontWeight: FontWeight.w500,
            fontSize: 15,
          ),
          if (iconWidget != null && !iconFirst) ...[
            const SizedBox(width: 5),
            iconWidget,
          ],
        ],
      ),
    );
  }
}