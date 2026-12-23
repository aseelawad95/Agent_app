

import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/features/favorite/data/source/favorite_api_service.dart';
import 'package:agent_app/features/favorite/domain/entities/favorite_entity.dart';
import 'package:agent_app/features/favorite/domain/repository/favorite_repo.dart';
import 'package:dartz/dartz.dart';





class  FavoriteRepositoryImpl extends  FavoriteRepository {
   final  FavoriteApiService favoriteApiService;
    FavoriteRepositoryImpl(this.favoriteApiService);

   @override
  Future<Either<Failure, List<FavoriteEntity>>> getFavoritesByUserId(String userId) async {
    final result = await favoriteApiService.getFavoritesByUserId(userId);

    return result.fold(
      (failure) => Left(failure),
      (favoriteModel) {
        final favorites = favoriteModel.map((model) => model.toEntity()).toList();
        return Right(favorites);
      },
    );
  }
@override
  Future<Either<Failure, bool>> toggleFavorite(int id, String userId) async {
    return await favoriteApiService.toggleFavorite(id, userId);
  }

}
