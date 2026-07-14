import 'package:equatable/equatable.dart';

import '../../domain/entities/farm.dart';

abstract class FarmsState extends Equatable {
  const FarmsState();

  @override
  List<Object?> get props => [];
}

class FarmsInitial extends FarmsState {}

class FarmsLoading extends FarmsState {}

class FarmsLoaded extends FarmsState {
  final List<Farm> farms;
  const FarmsLoaded(this.farms);

  @override
  List<Object?> get props => [farms];
}

class FarmsEmpty extends FarmsState {}

class FarmsError extends FarmsState {
  final String message;
  const FarmsError(this.message);

  @override
  List<Object?> get props => [message];
}
