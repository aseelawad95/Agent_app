import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:agent_app/features/property/domain/entities/property_details.dart';
import 'package:agent_app/features/property/presentation/widgets/state_card.dart';
import 'package:flutter/material.dart';

class StatsRow extends StatelessWidget {
  const StatsRow({super.key, required this.property});

  final PropertyDetails property;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: StatCard(
            icon: Icons.bed_outlined,
            value: '${property.bedrooms}',
            label: 'Bedrooms',
          ),
        ),
        SizedBox(width: context.sm),
        Expanded(
          child: StatCard(
            icon: Icons.bathtub_outlined,
            value: '${property.bathrooms}',
            label: 'Bathrooms',
          ),
        ),
        SizedBox(width: context.sm),
        Expanded(
          child: StatCard(
            icon: Icons.square_foot_outlined,
            value: '${property.area}',
            label: 'Sq. Ft.',
          ),
        ),
      ],
    );
  }
}