

import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/features/profile/data/models/user_model.dart';
import 'package:agent_app/features/profile/data/source/profile_api_service.dart';
import 'package:agent_app/features/profile/domain/entities/user.dart';
import 'package:agent_app/features/profile/domain/repository/profile_repo.dart';
import 'package:dartz/dartz.dart';







class  UserRepositoryImpl extends  ProfileRepository {
   final  ProfileApiService profileApiService;
    UserRepositoryImpl(this.profileApiService);

   @override
  Future<Either<Failure, User>> getUserById(String userId) async {
    final result = await profileApiService.getUserById(userId);

    return result.fold(
      (failure) => Left(failure),
      (userModel) {
        return Right(userModel.toEntity());
      },
    );
  }

@override
  Future<Either<Failure, UserModel>> editUser(String userId, UserModel user) {
    return profileApiService.editUser(userId, user);
  }
}
