import 'package:agent_app/core/usecase/usecase.dart';
import 'package:agent_app/features/auth/data/models/login_model.dart';
import 'package:agent_app/features/auth/domain/repository/auth_repo.dart';
import 'package:agent_app/service_locator.dart';
import 'package:dartz/dartz.dart';


class LoginUseCase implements UseCase<Either, LoginModel> {

  @override
  Future<Either> call({LoginModel ? param}) async {
    return sl<AuthRepository>().signin(param!);
  }
  
}