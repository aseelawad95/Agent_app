import 'package:agent_app/common/widgets/custom_text.dart';
import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/core/helper_function/responsive_extension.dart';
import 'package:agent_app/core/helper_function/token_helper.dart';
import 'package:agent_app/features/favorite/presentation/bloc/toggleFavorite/toggle_favorite_cubit.dart';
import 'package:agent_app/features/property/presentation/widgets/circle_icon_button.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ImageGallery extends StatelessWidget {
  const ImageGallery({
    super.key,
    required this.images,
    required this.currentIndex,
    required this.pageController,
    required this.onPageChanged,
    required this.isFavorite,
    required this.propertyId,
  });

  final List<String> images;
  final int currentIndex;
  final PageController pageController;
  final ValueChanged<int> onPageChanged;
  final bool isFavorite;
  final int propertyId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ToggleFavoriteCubit, ToggleFavoriteState>(
      builder: (context, state) {
        final cubit = context.read<ToggleFavoriteCubit>();
        final isFav = cubit.isFavoriteOr(propertyId, isFavorite);

        if (state is ToggleFavoriteError && state.propertyId == propertyId) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          });
        }
        return SizedBox(
          height: context.h(320),
          child: Stack(
            fit: StackFit.expand,
            children: [
              PageView.builder(
                controller: pageController,
                onPageChanged: onPageChanged,
                itemCount: images.length,
                itemBuilder: (context, index) {
                  return CachedNetworkImage(
                    imageUrl: images[index],
                    fit: BoxFit.cover,
                    memCacheWidth:
                        (MediaQuery.of(context).size.width *
                                MediaQuery.of(context).devicePixelRatio)
                            .round(),
                    placeholder: (context, url) => Container(
                      color: AppColors.textFieldColor,
                      child: Center(
                        child: SizedBox(
                          width: context.w(24),
                          height: context.w(24),
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        ),
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: AppColors.textFieldColor,
                      child: Icon(
                        Icons.image_not_supported_outlined,
                        size: context.w(40),
                        color: AppColors.textColor,
                      ),
                    ),
                  );
                },
              ),

              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.black26, Colors.transparent],
                    stops: [0.0, 0.3],
                  ),
                ),
              ),

              // App Bar
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.md,
                      vertical: context.sm,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CircleIconButton(
                          color: Colors.white,
                          icon: Icons.arrow_back,
                          onTap: () => Navigator.of(context).maybePop(),
                        ),
                        CustomText(
                          text: 'EstateGold',
                          color: Colors.white,
                          fontSize: context.sp(17),
                          fontWeight: FontWeight.w700,
                        ),
                        CircleIconButton(
                          color: isFav ? Colors.red : Colors.white,
                          icon: isFav
                              ? Icons.favorite
                              : Icons.favorite_border_outlined,
                          onTap: () async {
                            final userId = await TokenHelper.getUserId();
                            if (userId == null) return;
                            cubit.toggleFavorite(propertyId, userId);
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Photo counter
              Positioned(
                bottom: context.lg + context.h(10),
                right: context.md,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.w(10),
                    vertical: context.h(5),
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(
                     alpha: 0.55),
                    borderRadius: BorderRadius.circular(context.r(20)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.photo_camera_outlined,
                        size: context.w(13),
                        color: Colors.white,
                      ),
                      SizedBox(width: context.xs),
                      CustomText(
                        text: '${currentIndex + 1}/${images.length} Photos',
                        color: Colors.white,
                        fontSize: context.sp(11),
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}