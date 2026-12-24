import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/features/favorite/domain/entities/favorite_entity.dart';
import 'package:agent_app/features/favorite/domain/usecase/favorite_usecase.dart';
import 'package:agent_app/features/favorite/presentation/bloc/getFavoriteUser/get_favorite_user_cubit.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockUseCase extends Mock implements GetFavoritesByUserIdUseCase {}

class MockFailure extends Mock implements Failure {}

void main() {
  late MockUseCase useCase;

  setUp(() => useCase = MockUseCase());

  blocTest<GetFavoriteUserCubit, GetFavoriteUserState>(
    'success',
    build: () {
      when(() => useCase.call(param: '1'))
          .thenAnswer((_) async => const Right(<FavoriteEntity>[]));
      return GetFavoriteUserCubit(useCase);
    },
    act: (cubit) => cubit.getFavoritesByUserId('1'),
    expect: () => [
      isA<GetFavoriteUserLoading>(),
      isA<GetFavoriteUserLoaded>(),
    ],
  );

  blocTest<GetFavoriteUserCubit, GetFavoriteUserState>(
    'failure',
    build: () {
      final failure = MockFailure();
      when(() => failure.message).thenReturn('Server error');
      when(() => useCase.call(param: '1'))
          .thenAnswer((_) async => Left(failure));
      return GetFavoriteUserCubit(useCase);
    },
    act: (cubit) => cubit.getFavoritesByUserId('1'),
    expect: () => [
      isA<GetFavoriteUserLoading>(),
      isA<GetFavoriteUserError>(),
    ],
  );
}