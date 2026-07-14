import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/plot.dart';
import '../../domain/repositories/plot_repository.dart';
import '../datasources/plot_local_datasource.dart';

class PlotRepositoryImpl implements PlotRepository {
  final PlotLocalDataSource localDataSource;

  PlotRepositoryImpl(this.localDataSource);

  @override
  Future<Either<Failure, List<Plot>>> getPlots() async {
    try {
      final models = await localDataSource.getPlots();
      final plots = models.map((m) => m.toEntity()).toList();
      return Right(plots);
    } on FormatException {
      return const Left(ParsingFailure('Plot data is malformed'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}
