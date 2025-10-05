# ================================
# Stage 1: Build the Ballerina project
# ================================
FROM ballerina/ballerina:2201.8.4 AS builder

WORKDIR /home/ballerina

# Copy your Ballerina service
COPY passenger_service /home/ballerina/passenger_service

# Fix permissions
USER root
RUN chmod -R 777 /home/ballerina/passenger_service

# Build the Ballerina project
RUN bal build /home/ballerina/passenger_service

# ================================
# Stage 2: Runtime image
# ================================
FROM eclipse-temurin:17-jdk-alpine

WORKDIR /home/ballerina
COPY --from=builder /home/ballerina/passenger_service/target/bin/passenger_service.jar .

EXPOSE 9090

ENTRYPOINT ["java", "-jar", "passenger_service.jar"]
