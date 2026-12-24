import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:agent_app/features/property/domain/entities/property_details.dart';
import 'package:flutter/material.dart';

class TitleAndPriceSection extends StatelessWidget {
  const TitleAndPriceSection({
    super.key,
    required this.property,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  final PropertyDetails property;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: CustomText(
                text: property.title ?? "",
                color: AppColors.textColor,
                fontSize: context.sp(20),
                fontWeight: FontWeight.w700,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(width: context.sm),
            // InkWell(
            //   onTap: onFavoriteTap,
            //   customBorder: const CircleBorder(),
            //   child: Padding(
            //     padding: EdgeInsets.all(context.xs),
            //     child: Icon(
            //       isFavorite ? Icons.favorite : Icons.favorite_border,
            //       color: isFavorite ? Colors.redAccent : AppColors.grayColor,
            //       size: context.w(22),
            //     ),
            //   ),
            // ),
          ],
        ),
        SizedBox(height: context.xs),
        Row(
          children: [
            Icon(
              Icons.location_on_outlined,
              size: context.w(15),
              color: AppColors.textColor,
            ),
            SizedBox(width: context.xs),
            Expanded(
              child: CustomText(
                text: property.location?.country ?? '',
                color: AppColors.textColor,
                fontSize: context.sp(13),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        SizedBox(height: context.sm),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            CustomText(
              text: '\$${_formatPrice(property.price)}',
              color: AppColors.primaryColor,
              fontSize: context.sp(24),
              fontWeight: FontWeight.w800,
            ),
            // SizedBox(width: context.w(6)),
            // Padding(
            //   padding: EdgeInsets.only(bottom: context.h(3)),
            //   child: CustomText(
            //     text: '\$${_formatCompact(property.price)}',
            //     color: AppColors.grayColor,
            //     fontSize: context.sp(12),
            //     fontWeight: FontWeight.w500,
            //   ),
            // ),
          ],
        ),
      ],
    );
  }

  String _formatPrice(double value) {
    final s = value.toStringAsFixed(0);
    final buffer = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      final posFromEnd = s.length - i;
      buffer.write(s[i]);
      if (posFromEnd > 1 && posFromEnd % 3 == 1) buffer.write(',');
    }
    return buffer.toString();
  }

}