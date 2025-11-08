FROM maven:3.8.7-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml /app/parent-pom.xml
COPY person-service/pom.xml .
COPY person-service/src ./src
RUN mvn -f /app/parent-pom.xml install -N -DskipTests && \
    mvn clean package -DskipTests
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar
EXPOSE 8081
ENTRYPOINT ["java", "-jar", "app.jar"]
