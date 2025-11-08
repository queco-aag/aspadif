FROM maven:3.8.7-eclipse-temurin-17 AS build
WORKDIR /app
# Copy parent POM
COPY pom.xml /app/parent-pom.xml
# Copy service POM and source
COPY discovery-service/pom.xml .
COPY discovery-service/src ./src
# Install parent POM and build service
RUN mvn -f /app/parent-pom.xml install -N -DskipTests && \
    mvn clean package -DskipTests

FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar
EXPOSE 8761
ENTRYPOINT ["java", "-jar", "app.jar"]
