import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/features/profile/data/models/user_model.dart';
import 'package:agent_app/features/profile/domain/entities/user.dart';
import 'package:dartz/dartz.dart';



abstract class ProfileRepository {
     Future<Either<Failure, User>> getUserById(String userId);
     Future<Either<Failure, UserModel>> editUser(String userId, UserModel user);

}
