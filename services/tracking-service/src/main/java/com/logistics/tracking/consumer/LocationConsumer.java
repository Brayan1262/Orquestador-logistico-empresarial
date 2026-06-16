package com.logistics.tracking.consumer;

import com.logistics.events.tracking.LocationUpdatedEvent;
import com.logistics.tracking.repository.LocationRedisRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.apache.kafka.clients.consumer.ConsumerRecord;
import org.springframework.kafka.annotation.KafkaListener;
import org.springframework.stereotype.Component;

@Component
@Slf4j
@RequiredArgsConstructor
public class LocationConsumer {

    private final LocationRedisRepository redisRepository;

    @KafkaListener(topics = "fleet.tracking.locations", groupId = "tracking-service-group")
    public void consumeLocation(ConsumerRecord<String, LocationUpdatedEvent> record) {
        LocationUpdatedEvent event = record.value();
        log.info("Consumed event from Kafka - Vehicle ID: {}, Lat: {}, Lon: {}", 
                 event.getVehicleId(), event.getLatitude(), event.getLongitude());
        
        // Actualizar el estado en caliente (hot state) en Redis
        redisRepository.saveLatestLocation(event);
    }
}
