package com.logistics.tracking.repository;

import com.logistics.events.tracking.LocationUpdatedEvent;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.stereotype.Repository;

import java.time.Duration;

@Repository
@RequiredArgsConstructor
@Slf4j
public class LocationRedisRepository {

    private final RedisTemplate<String, Object> redisTemplate;
    
    // TTL of 1 hour for hot state locations
    private static final Duration HOT_STATE_TTL = Duration.ofHours(1);
    private static final String KEY_PREFIX = "vehicle:location:";

    public void saveLatestLocation(LocationUpdatedEvent event) {
        String key = KEY_PREFIX + event.getVehicleId();
        
        // Almacenamos el evento en caché (normalmente se proyectaría a un DTO de lectura)
        redisTemplate.opsForValue().set(key, event.toString(), HOT_STATE_TTL);
        
        log.debug("Saved latest location to Redis for vehicle: {}", event.getVehicleId());
    }

    public Object getLatestLocation(String vehicleId) {
        return redisTemplate.opsForValue().get(KEY_PREFIX + vehicleId);
    }
}
