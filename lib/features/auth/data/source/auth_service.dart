import 'package:agent_app/core/constants/api_urls.dart';
import 'package:agent_app/core/network/dio_client.dart';
import 'package:agent_app/features/auth/data/models/login_model.dart';
import 'package:agent_app/features/auth/data/models/send_sode_model.dart';
import 'package:agent_app/features/auth/data/models/signup_model.dart';
import 'package:agent_app/features/auth/data/models/verify_code_model.dart';
import 'package:agent_app/service_locator.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

abstract class AuthApiService {
  Future<Either> signup(SignupModel signupReq);
  Future<Either> signin(LoginModel loginReq);
  Future<Either> signinWithGoogle();
  Future<Either> sendCode(SendCodeModel sendCode);
  Future<Either> verifyCode(VerifyCodeModel verifyCode);
}

class AuthApiServiceImpl extends AuthApiService {
  Future<void>? _googleInit;

  @override
  Future<Either> signup(SignupModel signupReq) =>
      _post(ApiUrls.register, signupReq.toMap());

  @override
  Future<Either> signin(LoginModel loginReq) =>
      _post(ApiUrls.login, loginReq.toMap());

  @override
  Future<Either> signinWithGoogle() async {
    try {
      _googleInit ??= GoogleSignIn.instance.initialize(
        serverClientId: '183454279490-es0co1d0c508otlgang389ltqjssrncf.apps.googleusercontent.com',
      );
      await _googleInit;

      final account = await GoogleSignIn.instance.authenticate();
      final credential = GoogleAuthProvider.credential(
        idToken: account.authentication.idToken,
      );

      final userCredential =
          await FirebaseAuth.instance.signInWithCredential(credential);

      final firebaseToken = await userCredential.user?.getIdToken();
      if (firebaseToken == null) return const Left('Google sign-in failed');

      return _post(ApiUrls.googleLogin, {'idToken': firebaseToken});
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) return const Left('');
      return Left(e.description ?? 'Google sign-in failed');
    } on FirebaseAuthException catch (e) {
      return Left(e.message ?? 'Firebase sign-in failed');
    }
  }

  @override
  Future<Either> sendCode(SendCodeModel sendCode) =>
      _post(ApiUrls.sendCode, sendCode.toMap());

  @override
  Future<Either> verifyCode(VerifyCodeModel verifyCode) =>
      _post(ApiUrls.verifyCode, verifyCode.toMap());

  Future<Either> _post(String url, Object data) async {
    try {
      final response = await sl<DioClient>().post(url, data: data);
      return Right(response);
    } on DioException catch (e) {
      final body = e.response?.data;
      final message = body is Map ? body['message'] : null;
      return Left(message?.toString() ?? 'Connection error, please try again');
    }
  }
}