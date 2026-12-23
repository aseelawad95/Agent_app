import 'package:agent_app/core/usecase/usecase.dart';
import 'package:agent_app/features/auth/data/models/send_sode_model.dart';
import 'package:agent_app/features/auth/domain/repository/auth_repo.dart';
import 'package:agent_app/service_locator.dart';
import 'package:dartz/dartz.dart';


class SendCodeUseCase implements UseCase<Either, SendCodeModel> {

  @override
  Future<Either> call({SendCodeModel ? param}) async {
    return sl<AuthRepository>().sendCode(param!);
  }
  
}