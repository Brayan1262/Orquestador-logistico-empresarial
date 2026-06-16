import 'dart:convert';
import 'dart:html' as html;
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final Map<String, LatLng> _truckLocations = {};
  int _eventCount = 0;
  String _lastError = "";
  html.EventSource? _eventSource;

  @override
  void initState() {
    super.initState();
    _connectToSSE();
  }

  void _connectToSSE() {
    // Connect to API Gateway -> Tracking Service SSE endpoint
    final url = 'http://localhost:8000/api/v1/tracking/stream';
    _eventSource = html.EventSource(url);
    
    _eventSource!.addEventListener('location-update', (html.Event event) {
      try {
        final messageEvent = event as html.MessageEvent;
        final data = jsonDecode(messageEvent.data as String);
        
        final truckId = data['truckId'];
        final lat = (data['latitude'] as num).toDouble();
        final lon = (data['longitude'] as num).toDouble();
        
        setState(() {
          _truckLocations[truckId] = LatLng(lat, lon);
          _eventCount++;
          _lastError = "";
        });
      } catch (e) {
        setState(() {
          _lastError = "Parse error: $e";
        });
        print("Error parsing location: $e");
      }
    });

    _eventSource!.onError.listen((event) {
      setState(() {
        _lastError = "SSE Error: Connection lost or blocked by CORS";
      });
      print("SSE Error, reconnecting...");
    });
  }

  @override
  void dispose() {
    _eventSource?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('📍 Live Fleet Tracking ($_eventCount msgs)', style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.black54,
        elevation: 0,
        centerTitle: true,
        bottom: _lastError.isNotEmpty 
          ? PreferredSize(
              preferredSize: const Size.fromHeight(20),
              child: Container(color: Colors.red, width: double.infinity, child: Text(_lastError, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 12))),
            )
          : null,
      ),
      extendBodyBehindAppBar: true,
      body: FlutterMap(
        options: const MapOptions(
          initialCenter: LatLng(-12.04, -77.03), // Lima, Peru
          initialZoom: 12.0,
        ),
        children: [
          TileLayer(
            // Dark mode OpenStreetMap tiles (CartoDB Dark Matter)
            urlTemplate: 'https://{s}.basemaps.cartocdn.com/dark_all/{z}/{x}/{y}{r}.png',
            subdomains: const ['a', 'b', 'c', 'd'],
            userAgentPackageName: 'com.logistics.map',
          ),
          MarkerLayer(
            markers: _truckLocations.entries.map((entry) {
              return Marker(
                point: entry.value,
                width: 60,
                height: 60,
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.black87,
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: const Color(0xFF38BDF8)),
                      ),
                      child: Text(
                        entry.key, 
                        style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)
                      ),
                    ),
                    const Icon(Icons.local_shipping, color: Color(0xFF38BDF8), size: 30),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
