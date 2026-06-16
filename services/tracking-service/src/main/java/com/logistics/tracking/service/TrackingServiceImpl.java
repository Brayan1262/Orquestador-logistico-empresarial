package com.logistics.tracking.service;

import com.logistics.tracking.v1.IngestResponse;
import com.logistics.tracking.v1.LocationRequest;
import com.logistics.tracking.v1.TrackingServiceGrpc;
import com.logistics.tracking.producer.KafkaLocationProducer;
import io.grpc.stub.StreamObserver;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import net.devh.boot.grpc.server.service.GrpcService;

import java.util.concurrent.atomic.AtomicInteger;

@GrpcService
@Slf4j
@RequiredArgsConstructor
public class TrackingServiceImpl extends TrackingServiceGrpc.TrackingServiceImplBase {

    private final KafkaLocationProducer locationProducer;

    @Override
    public StreamObserver<LocationRequest> ingestLocation(StreamObserver<IngestResponse> responseObserver) {
        return new StreamObserver<LocationRequest>() {
            private final AtomicInteger processedCount = new AtomicInteger(0);

            @Override
            public void onNext(LocationRequest request) {
                log.debug("Received location update for vehicle: {}", request.getVehicleId());
                
                // Publish to Kafka
                locationProducer.publishLocationEvent(
                        request.getVehicleId(),
                        request.getDriverId(),
                        request.getLatitude(),
                        request.getLongitude(),
                        request.getSpeed(),
                        request.getHeading()
                );
                
                processedCount.incrementAndGet();
            }

            @Override
            public void onError(Throwable t) {
                log.error("Error in gRPC client stream: {}", t.getMessage());
            }

            @Override
            public void onCompleted() {
                log.info("Client stream completed. Processed {} locations.", processedCount.get());
                IngestResponse response = IngestResponse.newBuilder()
                        .setSuccess(true)
                        .setLocationsProcessed(processedCount.get())
                        .build();
                responseObserver.onNext(response);
                responseObserver.onCompleted();
            }
        };
    }
}
