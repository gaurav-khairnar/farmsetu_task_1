import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/plot_repository.dart';
import 'plots_state.dart';

class PlotsCubit extends Cubit<PlotsState> {
  final PlotRepository repository;

  PlotsCubit(this.repository) : super(PlotsInitial());

  Future<void> loadPlots() async {
    emit(PlotsLoading());
    final result = await repository.getPlots();
    result.match(
      (failure) => emit(PlotsError(failure.message)),
      (plots) => emit(plots.isEmpty ? PlotsEmpty() : PlotsLoaded(plots)),
    );
  }
}
