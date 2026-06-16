import 'package:equatable/equatable.dart';
import '../../domain/entities/location.dart';

abstract class TrackingState extends Equatable {
  const TrackingState();
  
  @override
  List<Object?> get props => [];
}

class TrackingInitial extends TrackingState {}

class TrackingConnecting extends TrackingState {}

class TrackingActive extends TrackingState {
  final Location location;

  const TrackingActive(this.location);

  @override
  List<Object?> get props => [location];
}

class TrackingError extends TrackingState {
  final String message;

  const TrackingError(this.message);

  @override
  List<Object?> get props => [message];
}
