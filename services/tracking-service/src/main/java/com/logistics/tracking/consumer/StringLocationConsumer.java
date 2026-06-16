package com.logistics.tracking.consumer;

import com.logistics.tracking.service.TrackingStreamService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.kafka.annotation.KafkaListener;
import org.springframework.stereotype.Component;

@Component
@Slf4j
@RequiredArgsConstructor
public class StringLocationConsumer {

    private final TrackingStreamService streamService;

    @KafkaListener(
        topics = "tracking.locations", 
        groupId = "tracking-service-ui-group",
        containerFactory = "stringKafkaListenerContainerFactory"
    )
    public void consumeRawLocation(String jsonLocation) {
        log.debug("Broadcasting to UI: {}", jsonLocation);
        streamService.broadcastLocation(jsonLocation);
    }
}
