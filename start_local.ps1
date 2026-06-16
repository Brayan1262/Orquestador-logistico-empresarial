Write-Host "=========================================================="
Write-Host " Iniciando Orquestador Logístico Empresarial (Entorno Local) "
Write-Host "=========================================================="

# 0. Verificar e Instalar Maven Portable si no existe
$mavenDir = "$PSScriptRoot\.maven\apache-maven-3.9.6\bin"
$mvnCmd = "mvn"

if (Get-Command "mvn" -ErrorAction SilentlyContinue) {
    Write-Host "[0/3] Apache Maven detectado en el sistema."
} else {
    if (-not (Test-Path "$mavenDir\mvn.cmd")) {
        Write-Host "[0/3] Maven no encontrado. Descargando versión portable (Esto solo pasará una vez)..."
        [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
        Invoke-WebRequest -Uri "https://archive.apache.org/dist/maven/maven-3/3.9.6/binaries/apache-maven-3.9.6-bin.zip" -OutFile "maven.zip"
        Write-Host "      Extrayendo Maven..."
        Expand-Archive -Path "maven.zip" -DestinationPath "$PSScriptRoot\.maven" -Force
        Remove-Item "maven.zip"
    }
    $mvnCmd = "$mavenDir\mvn.cmd"
    Write-Host "[0/3] Usando Maven portable local."
}

# 1. Levantar Infraestructura
Write-Host "`n[1/3] Levantando infraestructura con Docker Compose (Kafka, Postgres, Redis, Keycloak, Grafana)..."
docker-compose up -d

Write-Host "      Esperando unos segundos para que los servicios estén listos..."
Start-Sleep -Seconds 15

# 2. Compilar Microservicios (Esto autogenera las clases gRPC y Avro)
Write-Host "`n[2/3] Compilando microservicios y generando contratos..."
$services = @("tracking-service", "order-service", "fleet-service", "api-gateway")

foreach ($service in $services) {
    Write-Host " -> Compilando $service..."
    Set-Location "$PSScriptRoot\services\$service"
    & $mvnCmd clean install -DskipTests
    Set-Location "$PSScriptRoot"
}

Write-Host "`n[3/3] ¡Todo listo! Infraestructura arriba y código compilado."
Write-Host "----------------------------------------------------------"
Write-Host "Para arrancar los microservicios, abre terminales separadas y ejecuta:"
Write-Host " -> En services/tracking-service: & `"$mvnCmd`" spring-boot:run"
Write-Host " -> En services/api-gateway:      & `"$mvnCmd`" spring-boot:run"
Write-Host "----------------------------------------------------------"
Write-Host "PANEL DE CONTROL LOCAL:"
Write-Host " - API Gateway:        http://localhost:8000"
Write-Host " - Keycloak Admin:     http://localhost:8082"
Write-Host " - Grafana Metrics:    http://localhost:3000"
Write-Host " - Kafka UI:           http://localhost:8080"
Write-Host "=========================================================="
