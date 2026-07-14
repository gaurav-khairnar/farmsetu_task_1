import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failures.dart';
import '../entities/plot.dart';

abstract class PlotRepository {
  Future<Either<Failure, List<Plot>>> getPlots();
}
