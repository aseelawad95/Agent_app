// lib/features/property/presentation/widgets/property_list.dart
import 'package:agent_app/features/property/domain/entities/property.dart';
import 'package:agent_app/features/property/presentation/bloc/getproperty/getproperty_cubit.dart';
import 'package:agent_app/features/property/presentation/widgets/property_listview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class PropertyListPage extends StatelessWidget {
  const PropertyListPage({
    super.key,
    this.properties,
    this.asSliver = false,
    this.shrinkWrap = true,
    this.physics = const NeverScrollableScrollPhysics(),
  });

  final List<Property>? properties;
  final bool asSliver;
  final bool shrinkWrap;
  final ScrollPhysics physics;

  @override
  Widget build(BuildContext context) {
    if (properties != null) {
      return PropertyListView(
        properties: properties!,
        asSliver: asSliver,
        shrinkWrap: shrinkWrap,
        physics: physics,
      );
    }

    return BlocListener<GetPropertyCubit, GetPropertyState>(
      listener: (context, state) {
        if (state is GetpropertyError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: BlocBuilder<GetPropertyCubit, GetPropertyState>(
        builder: (context, state) {
          return switch (state) {
            GetpropertyLoading() => _wrap(
              const Center(child: CircularProgressIndicator()),
            ),
            GetpropertyError(:final message) => _wrap(
              Center(child: Text(message)),
            ),
            GetpropertyLoaded(:final property) => PropertyListView(
              properties: property,
              asSliver: asSliver,
              shrinkWrap: shrinkWrap,
              physics: physics,
            ),
            _ => _wrap(const SizedBox.shrink()),
          };
        },
      ),
    );
  }

  Widget _wrap(Widget child) =>
      asSliver ? SliverToBoxAdapter(child: child) : child;
}



