import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/datasources/websocket_location_datasource.dart';
import 'tracking_event.dart';
import 'tracking_state.dart';

class TrackingBloc extends Bloc<TrackingEvent, TrackingState> {
  final LocationDataSource locationDataSource;
  StreamSubscription? _locationSubscription;

  TrackingBloc({required this.locationDataSource}) : super(TrackingInitial()) {
    on<StartTrackingVehicle>(_onStartTrackingVehicle);
    on<LocationUpdated>(_onLocationUpdated);
    on<StopTracking>(_onStopTracking);
  }

  void _onStartTrackingVehicle(StartTrackingVehicle event, Emitter<TrackingState> emit) {
    emit(TrackingConnecting());
    
    // Cancelar subcripción previa si existe
    _locationSubscription?.cancel();
    
    try {
      _locationSubscription = locationDataSource
          .getVehicleLocationStream(event.vehicleId)
          .listen(
            (location) => add(LocationUpdated(location)),
            onError: (error) => emit(TrackingError("Error de conexión: $error")),
          );
    } catch (e) {
      emit(TrackingError(e.toString()));
    }
  }

  void _onLocationUpdated(LocationUpdated event, Emitter<TrackingState> emit) {
    emit(TrackingActive(event.location));
  }

  void _onStopTracking(StopTracking event, Emitter<TrackingState> emit) {
    _locationSubscription?.cancel();
    emit(TrackingInitial());
  }

  @override
  Future<void> close() {
    _locationSubscription?.cancel();
    return super.close();
  }
}
