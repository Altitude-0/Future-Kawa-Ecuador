# FutureKawa Ecuador Instance 🇪🇨

This repository contains the specific deployment configuration and application instance of the **FutureKawa** project for **Ecuador**. 
FutureKawa is a distributed IoT data pipeline designed to monitor container temperatures and manage alerting thresholds.

## Architecture 🏗️

This Ecuador instance relies on the **FutureKawa Software Product Line (SPL) Core Architecture**, and brings its own configurations. It is composed of the following distributed microservices:

1. **fk-ecuador-core**: The main backend service (Spring Boot) responsible for business logic, threshold evaluation, and PostgreSQL database management.
2. **fk-ecuador-mqtt**: The ingestion gateway that subscribes to the Mosquitto MQTT broker, enriches the raw sensor metrics, and forwards them to RabbitMQ.
3. **fk-ecuador-alerting**: The notification service that consumes alert events from RabbitMQ and dispatches warning emails via SMTP (MailHog).

### Infrastructure Stack
- **Database**: PostgreSQL
- **Message Broker (AMQP)**: RabbitMQ
- **IoT Broker (MQTT)**: Mosquitto
- **Email Testing**: MailHog

## Prerequisites ⚙️

- [Docker](https://www.docker.com/) and [Docker Compose](https://docs.docker.com/compose/)
- Java 17 (for local development)
- Maven (for local builds)

## Getting Started 🚀

To run the entire Ecuador infrastructure and microservices stack locally:

1. Clone this repository.
2. Navigate to the root directory:
   ```bash
   cd fk-ecuador
   ```
3. Start the stack using Docker Compose:
   ```bash
   docker compose up -d --build
   ```

This single command will build the Docker images for all three microservices and start them alongside PostgreSQL, RabbitMQ, Mosquitto, and MailHog.

### Accessing the Services

Once the stack is running, you can access the following local interfaces:
- **Backend API (Swagger UI)**: `http://localhost:8080/swagger-ui.html`
- **RabbitMQ Management Console**: `http://localhost:15672` (guest / guest)
- **MailHog (Email Inbox)**: `http://localhost:8025`

## CI/CD 🔄

This project is equipped with a GitHub Actions workflow (`.github/workflows/ci.yml`) that automatically:
- Builds the Java applications using Maven.
- Builds the Docker images for each service.
- Publishes the images to the GitHub Container Registry (GHCR).
- Sends status notifications to Discord.
