# Stage 1: Build the application (if using a multi-stage build for smaller image size)
FROM openjdk:17-jdk-slim AS build
WORKDIR /app
COPY .mvn/ .mvn
COPY mvnw pom.xml ./
RUN ./mvnw dependency:go-offline
COPY src ./src
RUN ./mvnw package -DskipTests

# Stage 2: Create the runtime image
FROM openjdk:17-jdk-slim
WORKDIR /app
COPY --from=build /app/target/*.jar springboot-k8-config.jar
EXPOSE 9090

# Command to run the application, specifying external configuration locations
ENTRYPOINT ["java", "-jar", "springboot-k8-config.jar"]