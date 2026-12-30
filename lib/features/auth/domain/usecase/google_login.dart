import 'package:agent_app/core/usecase/usecase.dart';
import 'package:agent_app/features/auth/domain/repository/auth_repo.dart';
import 'package:agent_app/service_locator.dart';
import 'package:dartz/dartz.dart';

class GoogleLoginUseCase implements UseCase<Either, dynamic> {
  @override
  Future<Either> call({dynamic param}) =>
      sl<AuthRepository>().signinWithGoogle();
}