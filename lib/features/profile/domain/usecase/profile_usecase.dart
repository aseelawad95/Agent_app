import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/core/usecase/usecase.dart';
import 'package:agent_app/features/profile/domain/entities/user.dart';
import 'package:agent_app/features/profile/domain/repository/profile_repo.dart';
import 'package:agent_app/service_locator.dart';
import 'package:dartz/dartz.dart';




class GetUserByIdUseCase implements UseCase<Either<Failure, User>, String> {
  @override
  Future<Either<Failure,User>> call({String? param}) async {
    return sl<ProfileRepository>().getUserById(param!);
  }
}