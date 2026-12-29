package com.commercex;

import org.springframework.boot.test.context.TestConfiguration;
import org.springframework.boot.testcontainers.service.connection.ServiceConnection;
import org.springframework.context.annotation.Bean;
import org.testcontainers.postgresql.PostgreSQLContainer;
import org.testcontainers.utility.DockerImageName;
import org.testcontainers.utility.MountableFile;

@TestConfiguration(proxyBeanMethods = false)
class TestcontainersConfiguration {

	@Bean
	@ServiceConnection
	PostgreSQLContainer postgresContainer() {
		// same image and schema file as docker-compose.yml
		return new PostgreSQLContainer(DockerImageName.parse("postgres:17"))
				.withCopyFileToContainer(MountableFile.forHostPath("../db/schema.sql", 0644),
						"/docker-entrypoint-initdb.d/01-schema.sql");
	}

}
