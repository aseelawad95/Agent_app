import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:agent_app/features/message/presentation/pages/message_page.dart';
import 'package:agent_app/features/property/domain/entities/owner.dart';
import 'package:agent_app/features/property/presentation/widgets/circle_icon_button.dart';
import 'package:flutter/material.dart';

class OwnerCard extends StatelessWidget {
  const OwnerCard({super.key, required this.owner, required this.propertyId});
  final Owner owner;
  final int propertyId;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(context.md),
      decoration: BoxDecoration(
        color: AppColors.grayColor,
        borderRadius: BorderRadius.circular(context.r(16)),
      ),
      child: Row(
        children: [
          SizedBox(width: context.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: owner.name,
                  color: AppColors.textColor,
                  fontSize: context.sp(12),
                ),
                SizedBox(height: context.xs),
                Row(
                  children: [
                    // ...List.generate(5, (i) {
                    //   final filled = i < owner.rating.round();
                    //   return Icon(
                    //     filled ? Icons.star : Icons.star_border,
                    //     size: context.w(13),
                    //     color: AppColors.secondaryColor,
                    //   );
                    // }),
                    SizedBox(width: context.xs),
                    CustomText(
                      text: '(${owner.phone})',
                      color: AppColors.primaryColor,
                      fontSize: context.sp(11),
                    ),
                  ],
                ),
              ],
            ),
          ),
          CircleIconButton(
            icon: Icons.message,
            onTap: () {
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => MessagePage(
                receiverId: owner.ownerId!,
              ownerName: owner.name,
              propertyId:propertyId,
              conversationId:null ,
              )));
            },
          ),
        ],
      ),
    );
  }
}