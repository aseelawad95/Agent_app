import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:agent_app/core/utils/format_price.dart';
import 'package:agent_app/features/favorite/presentation/widgets/favorite_button.dart';
import 'package:agent_app/features/property/presentation/widgets/verified_badge.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class PropertyCard extends StatelessWidget {
  final int id;
  final String imageUrl;
  final double price;
  final String title;
  final String listingType;
  final int beds;
  final int baths;
  final int sqft;
  final bool isVerified;
  final bool initialIsFavorite;
  final VoidCallback? onTap;

  const PropertyCard({
    super.key,
    required this.id,
    required this.imageUrl,
    required this.price,
    required this.title,
    required this.listingType,
    required this.beds,
    required this.baths,
    required this.sqft,
    this.isVerified = false,
    this.initialIsFavorite = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      // color: Colors.white,
      borderRadius: BorderRadius.circular(context.r(20)),
      clipBehavior: Clip.antiAlias,
      elevation: 2,
      // shadowColor: Colors.black.withOpacity(0.19),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildImageSection(context),
            Padding(
              padding: EdgeInsets.fromLTRB(
                context.md,
                context.h(14),
                context.md,
                context.md,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: context.sp(18),
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryText,
                    ),
                  ),
                  SizedBox(height: context.h(6)),
                  _buildLocationRow(context),
                  SizedBox(height: context.h(12)),
                  Divider(height: 1, color: AppColors.dividerColor),
                  _buildStatsRow(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageSection(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final devicePixelRatio = MediaQuery.of(context).devicePixelRatio;
    final cardWidth = screenWidth - context.w(40);
    final cacheWidth = (cardWidth * devicePixelRatio).round();
    final cacheHeight = (cacheWidth * 10 / 16).round();

    return AspectRatio(
      aspectRatio: 16 / 10,
      child: Stack(
        fit: StackFit.expand,
        children: [
          imageUrl.isNotEmpty
              ? CachedNetworkImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.cover,
                  memCacheWidth: cacheWidth,
                  memCacheHeight: cacheHeight,
                  fadeInDuration: const Duration(milliseconds: 200),
                  placeholder: (context, url) => Container(
                    color: AppColors.dividerColor,
                    child: Center(
                      child: SizedBox(
                        width: context.w(24),
                        height: context.w(24),
                        child: const CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: AppColors.dividerColor,
                    child: Icon(Icons.broken_image, size: context.w(32)),
                  ),
                )
              : Container(
                  color: AppColors.dividerColor,
                  child: Icon(Icons.image_not_supported, size: context.w(32)),
                ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.center,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(
                      alpha:  0.55),
                  ],
                ),
              ),
            ),
          ),
          if (isVerified)
            Positioned(
              top: context.h(14),
              left: context.w(14),
              child: const VerifiedBadge(),
            ),
          Positioned(
            top: context.h(14),
            right: context.w(14),
            child: FavoriteButton(
              propertyId: id,
              initialIsFavorite: initialIsFavorite,
            ),
          ),
          Positioned(
            left: context.md,
            bottom: context.h(14),
            child: Text(
            '${formatPrice(price)} JOD',
              style: TextStyle(
                fontSize: context.sp(24),
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationRow(BuildContext context) {
    return Row(
      children: [
        Icon(
          listingType == 'sale' ? Icons.sell_outlined : Icons.vpn_key_outlined,
          size: context.w(16),
          color: AppColors.grayColor,
        ),
        SizedBox(width: context.xs),
        Text(
          listingType,
          style: TextStyle(
            fontSize: context.sp(13),
            color: AppColors.grayColor,
          ),
        ),
      ],
    );
  }

  Widget _buildStatsRow(BuildContext context) {
    return Row(
      children: [
        _statItem(context, Icons.bed_outlined, '$beds Beds'),
        SizedBox(width: context.w(20)),
        _statItem(context, Icons.bathtub_outlined, '$baths Baths'),
        SizedBox(width: context.w(20)),
        _statItem(context, Icons.square_foot_outlined, '$sqft sqft'),
      ],
    );
  }

  Widget _statItem(BuildContext context, IconData icon, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: context.w(16), color: AppColors.primaryText),
        SizedBox(width: context.w(5)),
        Text(
          label,
          style: TextStyle(
            fontSize: context.sp(13),
            fontWeight: FontWeight.w500,
            color: AppColors.primaryText,
          ),
        ),
      ],
    );
  }
}