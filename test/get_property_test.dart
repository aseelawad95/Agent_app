import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/features/property/domain/entities/property.dart';
import 'package:agent_app/features/property/domain/entities/property_filter.dart';
import 'package:agent_app/features/property/domain/usecase/property_usecase.dart';
import 'package:agent_app/features/property/presentation/bloc/getproperty/getproperty_cubit.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockPropertyUseCase extends Mock implements PropertyUseCase {}

class MockFailure extends Mock implements Failure {}

void main() {
  late MockPropertyUseCase useCase;

  setUpAll(() => registerFallbackValue(const PropertyFilterParams()));
  setUp(() => useCase = MockPropertyUseCase());

  blocTest<GetPropertyCubit, GetPropertyState>(
    'success',
    build: () {
      when(() => useCase.call())
          .thenAnswer((_) async => const Right(<Property>[]));
      return GetPropertyCubit(useCase);
    },
    act: (cubit) => cubit.getAllProperties(),
    expect: () => [
      isA<GetpropertyLoading>(),
      isA<GetpropertyLoaded>(),
    ],
  );

  blocTest<GetPropertyCubit, GetPropertyState>(
    'failure',
    build: () {
      final failure = MockFailure();
      when(() => failure.message).thenReturn('Server error');
      when(() => useCase.call()).thenAnswer((_) async => Left(failure));
      return GetPropertyCubit(useCase);
    },
    act: (cubit) => cubit.getAllProperties(),
    expect: () => [
      isA<GetpropertyLoading>(),
      isA<GetpropertyError>(),
    ],
  );

  blocTest<GetPropertyCubit, GetPropertyState>(
    'empty search clears the old keyword',
    build: () {
      when(() => useCase.call(param: any(named: 'param')))
          .thenAnswer((_) async => const Right(<Property>[]));
      return GetPropertyCubit(useCase);
    },
    act: (cubit) async {
      await cubit.searchByKeyword('villa');
      await cubit.searchByKeyword('   ');
    },
    verify: (cubit) => expect(cubit.currentFilter.keyword, isNull),
  );
}