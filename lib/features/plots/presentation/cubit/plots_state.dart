import 'package:equatable/equatable.dart';

import '../../domain/entities/plot.dart';

abstract class PlotsState extends Equatable {
  const PlotsState();

  @override
  List<Object?> get props => [];
}

class PlotsInitial extends PlotsState {}

class PlotsLoading extends PlotsState {}

class PlotsLoaded extends PlotsState {
  final List<Plot> plots;
  const PlotsLoaded(this.plots);

  @override
  List<Object?> get props => [plots];
}

class PlotsEmpty extends PlotsState {}

class PlotsError extends PlotsState {
  final String message;
  const PlotsError(this.message);

  @override
  List<Object?> get props => [message];
}
