import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/core/usecase/usecase.dart';
import 'package:agent_app/features/favorite/domain/entities/toggle_entity.dart';
import 'package:agent_app/features/favorite/domain/repository/favorite_repo.dart';
import 'package:agent_app/service_locator.dart';
import 'package:dartz/dartz.dart';


class ToggleFavoriteUseCase implements UseCase<Either<Failure, bool>, ToggleFavoriteParams> {
  @override
  Future<Either<Failure, bool>> call({ToggleFavoriteParams? param}) async {
    return sl<FavoriteRepository>().toggleFavorite(param!.id, param.userId);
  }
}