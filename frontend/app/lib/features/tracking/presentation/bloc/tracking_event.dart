import 'package:equatable/equatable.dart';
import '../../domain/entities/location.dart';

abstract class TrackingEvent extends Equatable {
  const TrackingEvent();

  @override
  List<Object> get props => [];
}

class StartTrackingVehicle extends TrackingEvent {
  final String vehicleId;

  const StartTrackingVehicle(this.vehicleId);

  @override
  List<Object> get props => [vehicleId];
}

class StopTracking extends TrackingEvent {}

class LocationUpdated extends TrackingEvent {
  final Location location;

  const LocationUpdated(this.location);

  @override
  List<Object> get props => [location];
}
