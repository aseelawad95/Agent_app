import 'package:agent_app/core/constants/app_colors.dart';
import 'package:agent_app/core/helper_function/token_helper.dart';
import 'package:agent_app/features/favorite/presentation/bloc/toggleFavorite/toggle_favorite_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key, 
    required this.propertyId,
    required this.initialIsFavorite,
  });

  final int propertyId;
  final bool initialIsFavorite;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ToggleFavoriteCubit, ToggleFavoriteState>(
      builder: (context, state) {
        final cubit = context.read<ToggleFavoriteCubit>();
        final isFavorite = cubit.isFavorited(propertyId) ?? initialIsFavorite;

        if (state is ToggleFavoriteError && state.propertyId == propertyId) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          });
        }

        return GestureDetector(
          onTap: () async {
            final userId = await TokenHelper.getUserId();
            if (userId == null) return;
            cubit.toggleFavorite(propertyId, userId);
          },
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha:  0.25),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              size: 18,
              color: isFavorite ? AppColors.dangerColor : Colors.white,
            ),
          ),
        );
      },
    );
  }
}