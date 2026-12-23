import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/features/favorite/domain/entities/favorite_entity.dart';
import 'package:dartz/dartz.dart';


abstract class FavoriteRepository {
     Future<Either<Failure, List<FavoriteEntity>>> getFavoritesByUserId(String userId);
     Future<Either<Failure, bool>> toggleFavorite(int id, String userId);
}
