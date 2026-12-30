
import 'package:agent_app/features/auth/data/models/login_model.dart';
import 'package:agent_app/features/auth/data/models/send_sode_model.dart';
import 'package:agent_app/features/auth/data/models/signup_model.dart';
import 'package:agent_app/features/auth/data/models/verify_code_model.dart';
import 'package:dartz/dartz.dart';


abstract class AuthRepository {
  Future<Either> signup(SignupModel signupReq);
  Future<Either> signin(LoginModel loginReq);
  Future<Either> sendCode(SendCodeModel sendCode);
  Future<Either> verifyCode(VerifyCodeModel sendCode);
  Future<Either> signinWithGoogle();
  // Future<bool> isLoggedIn();
  // Future<Either> getUser();
  // Future<Either> logout();
}