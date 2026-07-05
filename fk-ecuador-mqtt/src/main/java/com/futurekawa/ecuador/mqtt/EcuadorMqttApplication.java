package com.futurekawa.ecuador.mqtt;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.ComponentScan;

/**
 * Point d'entrée de l'instance Équateur du service MQTT (pont Mosquitto → RabbitMQ).
 * Réutilise intégralement le socle futurekawa-mqtt-service via le component scan.
 */
@SpringBootApplication
@ComponentScan(basePackages = {"com.futurekawa"})
public class EcuadorMqttApplication {
    public static void main(String[] args) {
        SpringApplication.run(EcuadorMqttApplication.class, args);
    }
}
