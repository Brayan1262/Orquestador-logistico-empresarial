package com.logistics.tracking.service;

import org.springframework.stereotype.Service;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;
import lombok.extern.slf4j.Slf4j;
import java.io.IOException;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;

@Service
@Slf4j
public class TrackingStreamService {
    
    private final List<SseEmitter> emitters = new CopyOnWriteArrayList<>();

    public SseEmitter createEmitter() {
        SseEmitter emitter = new SseEmitter(Long.MAX_VALUE); // No timeout
        this.emitters.add(emitter);
        
        emitter.onCompletion(() -> this.emitters.remove(emitter));
        emitter.onTimeout(() -> {
            emitter.complete();
            this.emitters.remove(emitter);
        });
        emitter.onError((e) -> {
            emitter.completeWithError(e);
            this.emitters.remove(emitter);
        });
        
        log.info("New SSE client connected. Total clients: {}", emitters.size());
        return emitter;
    }

    public void broadcastLocation(String jsonLocation) {
        List<SseEmitter> deadEmitters = new java.util.ArrayList<>();
        
        this.emitters.forEach(emitter -> {
            try {
                emitter.send(SseEmitter.event()
                        .name("location-update")
                        .data(jsonLocation));
            } catch (IOException e) {
                deadEmitters.add(emitter);
            }
        });
        
        if (!deadEmitters.isEmpty()) {
            this.emitters.removeAll(deadEmitters);
            log.info("Removed {} dead SSE clients", deadEmitters.size());
        }
    }
}
