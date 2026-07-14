import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

import 'package:farmsetu_task_1/core/error/failures.dart';
import 'package:farmsetu_task_1/features/farms/domain/entities/farm.dart';
import 'package:farmsetu_task_1/features/farms/domain/repositories/farm_repository.dart';
import 'package:farmsetu_task_1/features/farms/presentation/cubit/farms_cubit.dart';
import 'package:farmsetu_task_1/features/farms/presentation/cubit/farms_state.dart';

class MockFarmRepository extends Mock implements FarmRepository {}

void main() {
  late MockFarmRepository repository;

  setUp(() {
    repository = MockFarmRepository();
  });

  const testFarm = Farm(
    id: 1,
    name: 'Test Farm',
    tag: '',
    farmerName: 'Test Farmer',
    verified: true,
    active: true,
    farmSetuQC: false,
    village: 'Test Village',
    taluka: 'Test Taluka',
    district: 'Nashik',
    state: 'Maharashtra',
    pincode: '422001',
    latitude: 19.99,
    longitude: 73.78,
  );

  blocTest<FarmsCubit, FarmsState>(
    'emits [Loading, Loaded] when repository returns farms',
    build: () {
      when(() => repository.getFarms())
          .thenAnswer((_) async => const Right([testFarm]));
      return FarmsCubit(repository);
    },
    act: (cubit) => cubit.loadFarms(),
    expect: () => [FarmsLoading(), const FarmsLoaded([testFarm])],
  );

  blocTest<FarmsCubit, FarmsState>(
    'emits [Loading, Error] when repository returns a failure',
    build: () {
      when(() => repository.getFarms())
          .thenAnswer((_) async => const Left(ParsingFailure('bad data')));
      return FarmsCubit(repository);
    },
    act: (cubit) => cubit.loadFarms(),
    expect: () => [FarmsLoading(), const FarmsError('bad data')],
  );

  blocTest<FarmsCubit, FarmsState>(
    'emits [Loading, Empty] when repository returns no farms',
    build: () {
      when(() => repository.getFarms())
          .thenAnswer((_) async => const Right([]));
      return FarmsCubit(repository);
    },
    act: (cubit) => cubit.loadFarms(),
    expect: () => [FarmsLoading(), isA<FarmsEmpty>()],
  );
}
