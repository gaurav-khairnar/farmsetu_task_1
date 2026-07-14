import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/farm.dart';
import '../../domain/repositories/farm_repository.dart';
import '../datasources/farm_local_datasource.dart';

class FarmRepositoryImpl implements FarmRepository {
  final FarmLocalDataSource localDataSource;

  FarmRepositoryImpl(this.localDataSource);

  @override
  Future<Either<Failure, List<Farm>>> getFarms() async {
    try {
      final models = await localDataSource.getFarms();
      final farms = models.map((m) => m.toEntity()).toList();
      return Right(farms);
    } on FormatException {
      return const Left(ParsingFailure('Farm data is malformed'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}
