import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/features/profile/data/models/user_model.dart';
import 'package:agent_app/features/profile/domain/usecase/edit_user_usecase.dart';
import 'package:agent_app/features/profile/presentation/bloc/editUser/edit_user_cubit.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockEditUserUseCase extends Mock implements EditUserUseCase {}

class MockFailure extends Mock implements Failure {}

void main() {
  late MockEditUserUseCase useCase;

  final user = UserModel(
    id: '1',
    userName: 'Test',
    email: 'test@test.com',
    phoneNumber: '0790000000',
  );

  setUpAll(() => registerFallbackValue(<String, Object>{}));
  setUp(() => useCase = MockEditUserUseCase());

  Future<void> edit(EditUserCubit cubit) => cubit.editUser(
        userId: user.id,
        userName: user.userName,
        email: user.email,
        phoneNumber: user.phoneNumber,
      );

  blocTest<EditUserCubit, EditUserState>(
    'success',
    build: () {
      when(() => useCase.call(param: any(named: 'param')))
          .thenAnswer((_) async => Right(user));
      return EditUserCubit(useCase);
    },
    act: edit,
    expect: () => [
      isA<EditUserLoading>(),
      isA<EditUserSuccess>(),
    ],
  );

  blocTest<EditUserCubit, EditUserState>(
    'failure',
    build: () {
      final failure = MockFailure();
      when(() => failure.message).thenReturn('Server error');
      when(() => useCase.call(param: any(named: 'param')))
          .thenAnswer((_) async => Left(failure));
      return EditUserCubit(useCase);
    },
    act: edit,
    expect: () => [
      isA<EditUserLoading>(),
      isA<EditUserError>(),
    ],
  );
}