Write-Host "Iniciando Simulador de Flota (Efecto WOW) 🚚✨" -ForegroundColor Cyan
Write-Host "Enviando telemetría GPS a Kafka en tiempo real. Presiona Ctrl+C para detener." -ForegroundColor Yellow

$i = 0
while ($true) {
    $i++
    $lat = -12.04 + (Get-Random -Minimum -100 -Maximum 100) / 10000.0
    $lon = -77.03 + (Get-Random -Minimum -100 -Maximum 100) / 10000.0
    $speed = Get-Random -Minimum 40 -Maximum 90
    $truckId = "TRK-" + ($i % 5 + 1)
    
    $json = "{ `"truckId`": `"$truckId`", `"latitude`": $lat, `"longitude`": $lon, `"speed`": $speed, `"timestamp`": `"$([datetime]::UtcNow.ToString('o'))`" }"
    
    Write-Host "[$i] Enviando: $json" -ForegroundColor Green
    
    # Enviar a Kafka
    $json | docker exec -i kafka-broker kafka-console-producer --bootstrap-server localhost:9092 --topic tracking.locations
    
    Start-Sleep -Seconds 2
}
