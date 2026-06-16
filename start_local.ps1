Write-Host "=========================================================="
Write-Host " Iniciando Orquestador Logístico Empresarial (Entorno Local) "
Write-Host "=========================================================="

# 1. Levantar Infraestructura
Write-Host "`n[1/3] Levantando infraestructura con Docker Compose (Kafka, Postgres, Redis, Keycloak, Grafana)..."
docker-compose up -d

Write-Host "Esperando unos segundos para que los servicios estén listos..."
Start-Sleep -Seconds 15

# 2. Compilar Microservicios (Esto autogenera las clases gRPC y Avro)
Write-Host "`n[2/3] Compilando microservicios y generando contratos con Maven..."
$services = @("tracking-service", "order-service", "fleet-service", "api-gateway")

foreach ($service in $services) {
    Write-Host " -> Compilando $service..."
    Set-Location "services/$service"
    # Requiere que tengas Maven (mvn) instalado y en el PATH
    mvn clean install -DskipTests
    Set-Location "../../"
}

Write-Host "`n[3/3] ¡Todo listo! Infraestructura arriba y código compilado."
Write-Host "----------------------------------------------------------"
Write-Host "Para arrancar los microservicios, abre terminales separadas y ejecuta:"
Write-Host " -> En services/tracking-service: mvn spring-boot:run"
Write-Host " -> En services/api-gateway:      mvn spring-boot:run"
Write-Host "----------------------------------------------------------"
Write-Host "PANEL DE CONTROL LOCAL:"
Write-Host " - API Gateway:        http://localhost:8000"
Write-Host " - Keycloak Admin:     http://localhost:8082"
Write-Host " - Grafana Metrics:    http://localhost:3000"
Write-Host " - Kafka UI:           http://localhost:8080"
Write-Host "=========================================================="
