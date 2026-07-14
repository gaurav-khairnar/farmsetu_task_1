import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failures.dart';
import '../entities/farm.dart';

abstract class FarmRepository {
  Future<Either<Failure, List<Farm>>> getFarms();
}
