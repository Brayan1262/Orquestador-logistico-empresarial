package com.logistics.tracking.producer;

import com.logistics.events.tracking.LocationUpdatedEvent;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.kafka.core.KafkaTemplate;
import org.springframework.stereotype.Component;

import java.time.Instant;

@Component
@RequiredArgsConstructor
@Slf4j
public class KafkaLocationProducer {

    private final KafkaTemplate<String, LocationUpdatedEvent> kafkaTemplate;
    private static final String TOPIC = "fleet.tracking.locations";

    public void publishLocationEvent(String vehicleId, String driverId, double lat, double lon, double speed, double heading) {
        LocationUpdatedEvent event = LocationUpdatedEvent.newBuilder()
                .setVehicleId(vehicleId)
                .setDriverId(driverId)
                .setLatitude(lat)
                .setLongitude(lon)
                .setSpeed(speed)
                .setHeading(heading)
                .setTimestamp(Instant.now().toEpochMilli())
                .build();

        kafkaTemplate.send(TOPIC, vehicleId, event).whenComplete((result, ex) -> {
            if (ex == null) {
                log.debug("Location event sent successfully for vehicle {} at offset {}", vehicleId, result.getRecordMetadata().offset());
            } else {
                log.error("Failed to send location event for vehicle {}", vehicleId, ex);
            }
        });
    }
}
