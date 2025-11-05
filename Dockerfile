FROM  eclipse-temurin:17-jdk-focal

COPY target/*.jar config-demo.jar

ENTRYPOINT ["java", "-jar", "config-demo.jar"]