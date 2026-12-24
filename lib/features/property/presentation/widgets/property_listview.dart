import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:agent_app/features/favorite/presentation/bloc/toggleFavorite/toggle_favorite_cubit.dart';
import 'package:agent_app/features/property/domain/entities/property.dart';
import 'package:agent_app/features/property/presentation/bloc/propertyDetails/property_details_cubit.dart';
import 'package:agent_app/features/property/presentation/pages/property_details_page.dart';
import 'package:agent_app/features/property/presentation/widgets/property_card.dart';
import 'package:agent_app/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PropertyListView extends StatelessWidget {
  const PropertyListView({
    super.key,
    required this.properties,
    required this.asSliver,
    required this.shrinkWrap,
    required this.physics,
  });

  final List<Property> properties;
  final bool asSliver;
  final bool shrinkWrap;
  final ScrollPhysics physics;

  @override
  Widget build(BuildContext context) {
    if (properties.isEmpty) {
      const empty = Center(child: Text('No properties found'));
      return asSliver ? const SliverToBoxAdapter(child: empty) : empty;
    }

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: sl<ToggleFavoriteCubit>()),
        BlocProvider(create: (_) => sl<PropertyDetailsCubit>()),
      ],
      child: BlocListener<PropertyDetailsCubit, PropertyDetailsState>(
        listener: _handlePropertyDetailsState,
        child: asSliver ? _buildSliverList() : _buildBoxList(context),
      ),
    );
  }

  Widget _buildSliverList() {
    return SliverList.separated(
      itemCount: properties.length,
      separatorBuilder: (context, _) => SizedBox(height: context.md),
      itemBuilder: (context, index) => _buildCard(properties[index], context),
    );
  }

  Widget _buildBoxList(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.only(bottom: context.md),
      shrinkWrap: shrinkWrap,
      physics: physics,
      itemCount: properties.length,
      separatorBuilder: (context, _) => SizedBox(height: context.md),
      itemBuilder: (context, index) => _buildCard(properties[index], context),
    );
  }

  Widget _buildCard(Property property, BuildContext context) {
    return RepaintBoundary(
      child: Padding(
        padding: EdgeInsets.only(bottom: context.h(10)),
        child: PropertyCard(
          key: ValueKey(property.id),
          id: property.id,
          sqft: property.area,
          baths: property.bathrooms,
          beds: property.bedrooms,
          imageUrl: property.images.isNotEmpty ? property.images[0] : '',
          price: property.price,
          title: property.title ?? '',
          listingType: property.location?.city ?? property.listingType,
          isVerified: true,
          initialIsFavorite: property.isFavourite,
          onTap: () => context
              .read<PropertyDetailsCubit>()
              .propertyDetails(property.id),
        ),
      ),
    );
  }

  void _handlePropertyDetailsState(
    BuildContext context,
    PropertyDetailsState state,
  ) {
    switch (state) {
      case PropertyDetailsLoading():
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => const Center(child: CircularProgressIndicator()),
        );
      case PropertyDetailsLoaded(:final propertyDetails):
        Navigator.pop(context);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PropertyDetailsPage(property: propertyDetails),
          ),
        );
      case PropertyDetailsError(:final message):
        Navigator.pop(context);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message)));
      default:
        break;
    }
  }
}