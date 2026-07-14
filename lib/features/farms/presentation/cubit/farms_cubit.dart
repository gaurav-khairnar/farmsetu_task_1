import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/farm_repository.dart';
import 'farms_state.dart';

class FarmsCubit extends Cubit<FarmsState> {
  final FarmRepository repository;

  FarmsCubit(this.repository) : super(FarmsInitial());

  Future<void> loadFarms() async {
    emit(FarmsLoading());
    final result = await repository.getFarms();
    result.match(
      (failure) => emit(FarmsError(failure.message)),
      (farms) => emit(farms.isEmpty ? FarmsEmpty() : FarmsLoaded(farms)),
    );
  }
}
