import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:agent_app/features/message/domain/entities/message_entity.dart';
import 'package:flutter/material.dart';

class MessageBubble extends StatelessWidget {
  final MessageEntity message;
  final bool isMine;

  const MessageBubble({
    super.key,
    required this.message,
    required this.isMine,
  });

  @override
  Widget build(BuildContext context) {
    final radius = Radius.circular(context.fieldRadius);
    final tailRadius = Radius.circular(context.r(4));

    return Align(
      alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: context.xs),
        padding: EdgeInsets.symmetric(
          horizontal: context.w(14),
          vertical: context.h(10),
        ),
        constraints: BoxConstraints(maxWidth: context.screenWidth * 0.75),
        decoration: BoxDecoration(
          color: isMine ? AppColors.primaryColor : AppColors.secondaryColor,
          borderRadius: BorderRadius.only(
            topLeft: radius,
            topRight: radius,
            bottomLeft: isMine ? radius : tailRadius,
            bottomRight: isMine ? tailRadius : radius,
          ),
        ),
        child: CustomText(
          text: message.content,
          color: isMine ? Colors.white : AppColors.primaryText,
          fontSize: context.sp(14),
          fontWeight: FontWeight.normal,
        ),
      ),
    );
  }
}