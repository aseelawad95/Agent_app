import 'package:agent_app/core/helper_function/responsive_extension.dart';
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
    final givenProperties = properties;
    if (givenProperties != null) return _buildList(context, givenProperties);

    return BlocBuilder<GetPropertyCubit, GetPropertyState>(
      builder: (context, state) {
        return switch (state) {
          GetpropertyLoading() => _wrap(
              const Center(child: CircularProgressIndicator()),
            ),
          GetpropertyError(:final message) => _wrap(
              _buildError(context, message),
            ),
          GetpropertyLoaded(:final property) => _buildList(context, property),
          _ => _wrap(const SizedBox.shrink()),
        };
      },
    );
  }

  Widget _buildList(BuildContext context, List<Property> items) {
    if (items.isEmpty) {
      return _wrap(
        Padding(
          padding: EdgeInsets.all(context.lg),
          child: const Center(child: Text('ما في عقارات حالياً')),
        ),
      );
    }

    return PropertyListView(
      properties: items,
      asSliver: asSliver,
      shrinkWrap: shrinkWrap,
      physics: physics,
    );
  }

  Widget _buildError(BuildContext context, String message) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message, textAlign: TextAlign.center),
          SizedBox(height: context.sm),
          TextButton(
            onPressed: () =>
                context.read<GetPropertyCubit>().getAllProperties(),
            child: const Text('حاول مرة ثانية'),
          ),
        ],
      ),
    );
  }

  Widget _wrap(Widget child) =>
      asSliver ? SliverToBoxAdapter(child: child) : child;
}