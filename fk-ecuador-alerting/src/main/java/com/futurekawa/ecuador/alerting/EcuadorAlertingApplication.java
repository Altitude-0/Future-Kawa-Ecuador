package com.futurekawa.ecuador.alerting;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.ComponentScan;

/**
 * Point d'entrée de l'instance Équateur du service d'alerting (consomme les alertes → envoie les mails).
 * Réutilise intégralement le socle futurekawa-alerting-service via le component scan.
 */
@SpringBootApplication
@ComponentScan(basePackages = {"com.futurekawa"})
public class EcuadorAlertingApplication {
    public static void main(String[] args) {
        SpringApplication.run(EcuadorAlertingApplication.class, args);
    }
}
