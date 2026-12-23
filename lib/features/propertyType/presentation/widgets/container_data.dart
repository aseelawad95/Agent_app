import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/constants/app_colors.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class ContainerData extends StatelessWidget {
  const ContainerData({
    super.key,
    required this.color,
    required this.icon,
    required this.text,
  });

  final Color color;
  final String icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.all(6),
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.grayColor, width: 2),
          ),
          child: Center(
            child: CachedNetworkImage(
              imageUrl: icon,
              fit: BoxFit.cover,
              width: 22,
              height: 22,
              placeholder: (context, url) => const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
              errorWidget: (context, url, error) =>
                  const Icon(Icons.broken_image, size: 14),
            ),
          ),
        ),
        CustomText(
          text: text,
          color: Colors.black,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
      ],
    );
  }
}