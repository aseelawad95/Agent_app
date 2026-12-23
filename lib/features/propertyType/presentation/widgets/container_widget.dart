import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/features/propertyType/presentation/bloc/property_type_cubit.dart';
import 'package:agent_app/features/propertyType/presentation/pages/property_type_details.dart';
import 'package:agent_app/features/propertyType/presentation/widgets/container_data.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class ContainerWidget extends StatelessWidget {
  const ContainerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PropertyTypeCubit, PropertyTypeState>(
      builder: (context, state) {
        if (state is PropertyTypeLoading) {
          return const SizedBox(height: 80, child: Center(child: CircularProgressIndicator()));
        }
        if (state is PropertyTypeError) {
          return SizedBox(height: 80, child: Center(child: CustomText(text: state.message, color: Colors.red)));
        }
        if (state is PropertyTypeLoaded) {
          final propertyType = state.propertyType;
          if (propertyType.isEmpty) {
            return const SizedBox(height: 80, child: Center(child: Text("No Property Type found")));
          }
          return Align(
            alignment: Alignment.topLeft,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(propertyType.length, (index) {
                  final type = propertyType[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PropertyTypeDetailsPage(
                            typeName: type.name,
                            properties: type.properties!,
                          ),
                        ),
                      );
                    },
                    child: ContainerData(
                      color: Colors.white,
                      icon: type.icon,
                      text: type.name,
                    ),
                  );
                }),
              ),
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}

