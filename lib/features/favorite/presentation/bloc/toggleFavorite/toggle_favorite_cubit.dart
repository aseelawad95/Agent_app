import 'package:agent_app/features/favorite/domain/entities/toggle_entity.dart';
import 'package:agent_app/features/favorite/domain/usecase/toggle_favorite_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';


part 'toggle_favorite_state.dart';

class ToggleFavoriteCubit extends Cubit<ToggleFavoriteState> {
  final ToggleFavoriteUseCase toggleFavoriteUseCase;

  final Map<int, bool> _favoriteOverrides = {};

  ToggleFavoriteCubit(this.toggleFavoriteUseCase)
      : super(ToggleFavoriteInitial());

  bool? isFavorited(int propertyId) => _favoriteOverrides[propertyId];

  bool isFavoriteOr(int propertyId, bool apiValue) =>
      _favoriteOverrides[propertyId] ?? apiValue;

  Future<void> toggleFavorite(int propertyId, String userId) async {
    emit(ToggleFavoriteLoading(propertyId));

    final result = await toggleFavoriteUseCase.call(
      param: ToggleFavoriteParams(id: propertyId, userId: userId),
    );

    result.fold(
      (failure) => emit(
        ToggleFavoriteError(propertyId: propertyId, message: failure.message),
      ),
      (isFavorited) {
        _favoriteOverrides[propertyId] = isFavorited;
        emit(ToggleFavoriteLoaded(
          propertyId: propertyId,
          isFavorited: isFavorited,
        ));
      },
    );
  }
}