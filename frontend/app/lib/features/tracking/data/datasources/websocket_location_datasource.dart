import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../../domain/entities/location.dart';

abstract class LocationDataSource {
  Stream<Location> getVehicleLocationStream(String vehicleId);
}

class WebSocketLocationDataSource implements LocationDataSource {
  final String baseUrl;
  
  WebSocketLocationDataSource({required this.baseUrl});

  @override
  Stream<Location> getVehicleLocationStream(String vehicleId) {
    // Conectamos al Gateway que expone el WebSocket
    final channel = WebSocketChannel.connect(
      Uri.parse('ws://$baseUrl/ws/tracking/$vehicleId'),
    );

    return channel.stream.map((event) {
      final data = jsonDecode(event);
      return Location(
        vehicleId: data['vehicleId'],
        latitude: data['latitude'].toDouble(),
        longitude: data['longitude'].toDouble(),
        speed: data['speed'].toDouble(),
        heading: data['heading'].toDouble(),
        timestamp: DateTime.fromMillisecondsSinceEpoch(data['timestamp']),
      );
    });
  }
}
