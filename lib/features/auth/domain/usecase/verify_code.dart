import 'package:agent_app/core/usecase/usecase.dart';
import 'package:agent_app/features/auth/data/models/verify_code_model.dart';
import 'package:agent_app/features/auth/domain/repository/auth_repo.dart';
import 'package:agent_app/service_locator.dart';
import 'package:dartz/dartz.dart';


class VerifyCodeUseCase implements UseCase<Either, VerifyCodeModel> {

  @override
  Future<Either> call({VerifyCodeModel ? param}) async {
    return sl<AuthRepository>().verifyCode(param!);
  }
  
}