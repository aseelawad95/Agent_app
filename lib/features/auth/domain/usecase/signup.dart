import 'package:agent_app/core/usecase/usecase.dart';
import 'package:agent_app/features/auth/data/models/signup_model.dart';
import 'package:agent_app/features/auth/domain/repository/auth_repo.dart';
import 'package:agent_app/service_locator.dart';
import 'package:dartz/dartz.dart';


class SignUpUseCase implements UseCase<Either, SignupModel> {

  @override
  Future<Either> call({SignupModel ? param}) async {
    return sl<AuthRepository>().signup(param!);
  }
  
}