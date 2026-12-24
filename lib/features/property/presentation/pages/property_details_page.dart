import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:agent_app/core/helper_function/token_helper.dart';
import 'package:agent_app/features/favorite/presentation/bloc/toggleFavorite/toggle_favorite_cubit.dart';
import 'package:agent_app/features/property/domain/entities/property_details.dart';
import 'package:agent_app/features/property/presentation/widgets/description_text.dart';
import 'package:agent_app/features/property/presentation/widgets/image_gallery.dart';
import 'package:agent_app/features/property/presentation/widgets/map_preview.dart';
import 'package:agent_app/features/property/presentation/widgets/owner_card.dart';
import 'package:agent_app/features/property/presentation/widgets/section_title.dart';
import 'package:agent_app/features/property/presentation/widgets/stats_row.dart';
import 'package:agent_app/features/property/presentation/widgets/title_and_price_section.dart';
import 'package:agent_app/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PropertyDetailsPage extends StatefulWidget {
  const PropertyDetailsPage({super.key, required this.property});

  final PropertyDetails property;

  @override
  State<PropertyDetailsPage> createState() => _PropertyDetailsPageState();
}

class _PropertyDetailsPageState extends State<PropertyDetailsPage> {
  final PageController _pageController = PageController();
  int _currentImage = 0;
  bool _isDescriptionExpanded = false;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final property = widget.property;

    return BlocProvider.value(
      value: sl<ToggleFavoriteCubit>(),
      child: Scaffold(
        backgroundColor: AppColors.primaryColor,
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: ImageGallery(
                propertyId: property.id,
                isFavorite: property.isFavourite,
                images: property.images,
                currentIndex: _currentImage,
                pageController: _pageController,
                onPageChanged: (i) => setState(() => _currentImage = i),
              ),
            ),
            SliverToBoxAdapter(
              child: Transform.translate(
                offset: Offset(0, -context.h(20)),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(context.r(24)),
                    ),
                  ),
                  padding: EdgeInsets.fromLTRB(
                    context.md,
                    context.lg,
                    context.md,
                    context.md,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      BlocBuilder<ToggleFavoriteCubit, ToggleFavoriteState>(
                        builder: (context, _) {
                          final cubit = context.read<ToggleFavoriteCubit>();
                          return TitleAndPriceSection(
                            property: property,
                            isFavorite: cubit.isFavoriteOr(
                              property.id,
                              property.isFavourite,
                            ),
                            onFavoriteTap: () async {
                              final userId = await TokenHelper.getUserId();
                              if (userId == null) return;
                              cubit.toggleFavorite(property.id, userId);
                            },
                          );
                        },
                      ),
                      SizedBox(height: context.lg),
                      StatsRow(property: property),
                      SizedBox(height: context.lg),
                      SectionTitle(title: 'Property Description'),
                      SizedBox(height: context.sm),
                      DescriptionText(
                        text: property.description ?? "",
                        isExpanded: _isDescriptionExpanded,
                        onToggle: () => setState(
                          () => _isDescriptionExpanded =
                              !_isDescriptionExpanded,
                        ),
                      ),
                      SizedBox(height: context.lg),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SectionTitle(title: 'Location'),
                          if (property.location != null)
                            CustomText(
                              text: 'View On Map',
                              color: AppColors.primaryColor,
                              fontSize: context.sp(13),
                              fontWeight: FontWeight.w600,
                              onTap: () {
                                // Navigator.push(
                                //   context,
                                //   MaterialPageRoute(
                                //     builder: (_) => LocationMapScreen(
                                //       location: property.location!,
                                //     ),
                                //   ),
                                // );
                              },
                            ),
                        ],
                      ),
                      SizedBox(height: context.sm),
                      if (property.location != null)
                        MapPreview(location: property.location!)
                      else
                        Container(
                          height: context.h(140),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(context.r(16)),
                          ),
                          alignment: Alignment.center,
                          child: CustomText(
                            text: 'Location not available',
                            color: Colors.grey,
                            fontSize: context.sp(14),
                          ),
                        ),
                      SizedBox(height: context.lg),
                      SectionTitle(title: 'Listing Owner'),
                      SizedBox(height: context.sm),
                      OwnerCard(
                        owner: property.owner,
                        propertyId: property.id,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}