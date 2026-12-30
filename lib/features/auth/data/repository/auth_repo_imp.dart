import 'package:agent_app/features/auth/data/models/login_model.dart';
import 'package:agent_app/features/auth/data/models/send_sode_model.dart';
import 'package:agent_app/features/auth/data/models/signup_model.dart';
import 'package:agent_app/features/auth/data/models/verify_code_model.dart';
import 'package:agent_app/features/auth/data/source/auth_service.dart';
import 'package:agent_app/features/auth/domain/repository/auth_repo.dart';
import 'package:agent_app/service_locator.dart';
import 'package:dartz/dartz.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepositoryImpl extends AuthRepository {
  @override
  Future<Either> signin(LoginModel loginReq) =>
      _saveToken(sl<AuthApiService>().signin(loginReq));

  @override
  Future<Either> signup(SignupModel signupReq) =>
      _saveToken(sl<AuthApiService>().signup(signupReq));

  @override
  Future<Either> signinWithGoogle() =>
      _saveToken(sl<AuthApiService>().signinWithGoogle());

  @override
  Future<Either> sendCode(SendCodeModel sendCode) =>
      sl<AuthApiService>().sendCode(sendCode);

  @override
  Future<Either> verifyCode(VerifyCodeModel verifyCode) =>
      sl<AuthApiService>().verifyCode(verifyCode);

  Future<Either> _saveToken(Future<Either> request) async {
    final result = await request;

    return result.fold<Future<Either>>(
      (error) async => Left(error),
      (response) async {
        try {
          final token = response.data['accessToken'];
          if (token == null) return const Left('Token not found in response');

          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('token', token);
          return Right(response);
        } catch (e) {
          return const Left('Could not complete sign-in');
        }
      },
    );
  }
}