# 🚚 Orquestador Logístico Empresarial

> Un sistema empresarial moderno y altamente escalable para el seguimiento y orquestación de flotas logísticas en tiempo real. Construido con arquitectura de microservicios orientada a eventos, diseñado para procesar miles de coordenadas GPS por segundo y visualizarlas en un centro de comando interactivo.
>
> ![Java](https://img.shields.io/badge/JAVA-17-ED8B00?style=for-the-badge&logo=java&logoColor=white) ![Spring Boot](https://img.shields.io/badge/SPRING_BOOT-3-6DB33F?style=for-the-badge&logo=spring-boot&logoColor=white) ![Flutter](https://img.shields.io/badge/FLUTTER-02569B?style=for-the-badge&logo=flutter&logoColor=white) ![Kafka](https://img.shields.io/badge/KAFKA-231F20?style=for-the-badge&logo=apachekafka&logoColor=white) ![Keycloak](https://img.shields.io/badge/KEYCLOAK-OAuth2-orange?style=for-the-badge&logo=keycloak&logoColor=white) ![PostgreSQL](https://img.shields.io/badge/POSTGRESQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)

---

## 🌟 Características Principales (Efecto WOW)

* **🗺️ Centro de Comando en Vivo:** Mapa interactivo en Modo Oscuro que muestra la posición exacta de los camiones de la flota moviéndose en tiempo real.
* **⚡ Streaming Ultrarrápido:** Flujo de datos bidireccional desde un simulador de tráfico hacia Kafka, consumido por Java y enviado al frontend mediante *Server-Sent Events (SSE)*.
* **🔐 Seguridad de Grado Empresarial:** API Gateway centralizado que valida tokens JWT emitidos por un servidor Keycloak personalizado (con interfaz Glassmorphism).
* **📊 Observabilidad Total:** Métricas del sistema en tiempo real capturadas por Prometheus y visualizadas en dashboards hermosos de Grafana.

---

## 🛠️ Stack Tecnológico

### Backend & Core
* **Java 17 / Spring Boot 3** (Microservicios)
* **Spring Cloud Gateway** (Enrutamiento y Seguridad L7)
* **Spring Security / OAuth2** (Protección de rutas y validación de tokens)
* **Apache Kafka** (Bus de eventos de alto rendimiento)
* **Redis** (Caché en caliente para ubicaciones en tiempo real)
* **PostgreSQL** (Almacenamiento persistente de operaciones)

### Frontend
* **Flutter Web** (Framework UI reactivo)
* **flutter_map & Leaflet** (Motor de renderizado de mapas)
* **Dart:html EventSource** (Consumo nativo de SSE)

### Infraestructura & DevOps
* **Docker & Docker Compose** (Contenerización de la infraestructura)
* **Keycloak v23** (Identity & Access Management)
* **Prometheus & Grafana** (Monitoreo y Alertas)

---

## 📂 Arquitectura del Proyecto

```text
📦 orquestador-logistico-empresarial
 ┣ 📂 infra               # Configuraciones de Infraestructura
 ┃ ┣ 📂 db                # Scripts de inicialización PostgreSQL
 ┃ ┣ 📂 keycloak          # Tema personalizado UI (Logistics Theme)
 ┃ ┗ 📂 prometheus        # Reglas de scrapeo de métricas
 ┣ 📂 logistics_frontend  # Aplicación Web en Flutter (Centro de Comando)
 ┣ 📂 services            # Código fuente de los Microservicios
 ┃ ┣ 📂 api-gateway       # Puerta de enlace y validación JWT
 ┃ ┗ 📂 tracking-service  # Consumidor Kafka y publicador SSE
 ┣ 📜 docker-compose.yml  # Orquestación de infraestructura (8 contenedores)
 ┗ 📜 simulate_traffic.ps1 # Simulador inyector de telemetría GPS
```

---

## 🚀 Guía de Inicio Rápido (Quickstart)

### 1. Levantar la Infraestructura
Asegúrate de tener Docker instalado e iniciado. Abre una terminal en la raíz del proyecto y ejecuta:
```bash
docker-compose up -d
```
*Esto iniciará Postgres, Redis, Zookeeper, Kafka, Schema Registry, Keycloak, Prometheus y Grafana.*

### 2. Iniciar los Microservicios (Java)
Abre el proyecto en tu IDE favorito (IntelliJ IDEA, Eclipse, VSCode) e inicia los servicios en este orden:
1. `ApiGatewayApplication` (Puerto 8000)
2. `TrackingServiceApplication` (Puerto 8081)

### 3. Lanzar el Mapa del Centro de Comando (Flutter)
Abre un **Símbolo del Sistema (cmd) como Administrador** (requerido en Windows para enlaces simbólicos de Flutter) y ejecuta:
```cmd
cd logistics_frontend
flutter pub get
flutter run -d chrome
```

### 4. Encender la Flota de Camiones (Simulador)
Abre una nueva terminal de PowerShell en la raíz del proyecto para empezar a inyectar tráfico GPS en vivo hacia Kafka:
```powershell
powershell -ExecutionPolicy Bypass -File .\simulate_traffic.ps1
```

¡Vuelve a la pestaña de Chrome donde se abrió el mapa de Flutter y disfruta viendo a la flota moverse por las calles de Lima en tiempo real! 🚚💨

---

## 🔑 Accesos y Credenciales por Defecto

| Servicio | URL Local | Usuario | Contraseña |
| :--- | :--- | :--- | :--- |
| **Keycloak Admin Console** | `http://localhost:8082` | `admin` | `admin` |
| **Keycloak (Login Prueba)** | *Cualquier app protegida* | `brayan` | `123456` |
| **Grafana Dashboards** | `http://localhost:3000` | `admin` | `admin` |
| **Kafka UI** | `http://localhost:8089` | N/A | N/A |

---

## 👨‍💻 Autor

**Brayan Jair Chavez Oscor**
*Ingeniería de Software / Arquitectura Backend*

[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Brayan1262)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/brayan-chavez-218088334/)
[![Portfolio](https://img.shields.io/badge/Portfolio-000000?style=for-the-badge&logo=web&logoColor=white)](https://brayan1262.github.io/portafolio-brayan/)

> *Diseñado e implementado con arquitectura empresarial para escalar sin límites. ¡Listo para revolucionar la logística!*
