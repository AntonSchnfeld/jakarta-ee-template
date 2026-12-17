FROM maven:3.9.9-eclipse-temurin-21 AS build
WORKDIR /workspace
COPY pom.xml ./
COPY api/pom.xml api/pom.xml
COPY server/pom.xml server/pom.xml
COPY client/pom.xml client/pom.xml
COPY api/ api/
COPY server/ server/
RUN mvn -B -pl server -am package
FROM quay.io/wildfly/wildfly-ee-10:40.0.0.Final-jdk21
COPY --from=build --chown=jboss:root /workspace/server/target/server.war /opt/jboss/wildfly/standalone/deployments/server.war
COPY --chown=jboss:root docker/wildfly/entrypoint.sh /opt/jboss/entrypoint.sh
ENTRYPOINT ["/bin/bash", "/opt/jboss/entrypoint.sh"]
