package com.futurekawa.ecuador.core;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.domain.EntityScan;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;

/**
 * Point d'entrée de l'instance Équateur du service Core.
 *
 * <p>Aucune logique métier n'est réécrite ici : l'instance importe le socle générique
 * (futurekawa-backend-core) comme dépendance et se contente de scanner ses composants,
 * entités et repositories. Les spécificités pays (seuils, seed, pays) sont fournies par
 * configuration dans {@code application.yaml}.
 */
@SpringBootApplication(scanBasePackages = {"com.futurekawa"})
@EntityScan(basePackages = {"com.futurekawa.entity"})
@EnableJpaRepositories(basePackages = {"com.futurekawa.repository"})
public class EcuadorCoreApplication {
    public static void main(String[] args) {
        SpringApplication.run(EcuadorCoreApplication.class, args);
    }
}
