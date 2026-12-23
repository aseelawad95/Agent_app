import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/core/usecase/usecase.dart';
import 'package:agent_app/features/favorite/domain/entities/favorite_entity.dart';
import 'package:agent_app/features/favorite/domain/repository/favorite_repo.dart';
import 'package:agent_app/service_locator.dart';
import 'package:dartz/dartz.dart';


class GetFavoritesByUserIdUseCase implements UseCase<Either<Failure, List<FavoriteEntity>>, String> {
  @override
  Future<Either<Failure, List<FavoriteEntity>>> call({String? param}) async {
    return sl<FavoriteRepository>().getFavoritesByUserId(param!);
  }
}