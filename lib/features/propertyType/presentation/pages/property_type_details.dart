import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/features/property/domain/entities/property.dart';
import 'package:agent_app/features/property/presentation/pages/property_list_page.dart';
import 'package:flutter/material.dart';


class PropertyTypeDetailsPage extends StatelessWidget {
  const PropertyTypeDetailsPage({
    super.key,
    required this.typeName,
    required this.properties,
  });

  final String typeName;
  final List<Property> properties;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: CustomText(
          text: typeName,
          color: Colors.black,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 12),
        child: SingleChildScrollView(
          child: PropertyListPage(properties: properties),
        ),
      ),
    );
  }
}