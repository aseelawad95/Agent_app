import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/core/usecase/usecase.dart';
import 'package:agent_app/features/profile/data/models/user_model.dart';
import 'package:agent_app/features/profile/domain/repository/profile_repo.dart';
import 'package:agent_app/service_locator.dart';
import 'package:dartz/dartz.dart';




class EditUserUseCase implements UseCase<Either<Failure, UserModel>, Map<String, dynamic>> {
  @override
  Future<Either<Failure, UserModel>> call({Map<String, dynamic>? param}) async {
    final userId = param?['userId'] as String;
    final user = param?['user'] as UserModel;
    return sl<ProfileRepository>().editUser(userId, user);
  }
}