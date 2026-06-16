import 'package:equatable/equatable.dart';

class Location extends Equatable {
  final String vehicleId;
  final double latitude;
  final double longitude;
  final double speed;
  final double heading;
  final DateTime timestamp;

  const Location({
    required this.vehicleId,
    required this.latitude,
    required this.longitude,
    required this.speed,
    required this.heading,
    required this.timestamp,
  });

  @override
  List<Object?> get props => [vehicleId, latitude, longitude, speed, heading, timestamp];
}
