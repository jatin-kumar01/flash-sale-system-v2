# Build stage
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app

# Root parent pom.xml aur common module copy karo
COPY pom.xml .
COPY common ./common

# inventory-service ka pom aur source copy karo
COPY inventory-service/pom.xml ./inventory-service/pom.xml
COPY inventory-service/src ./inventory-service/src

# 1. Parent POM install karo (-N = non-recursive)
RUN mvn -N install -DskipTests
# 2. common module install karo
RUN mvn -f common/pom.xml clean install -DskipTests
# 3. inventory-service build karo
RUN mvn -f inventory-service/pom.xml clean package -DskipTests

# Run stage
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
COPY --from=build /app/inventory-service/target/*.jar app.jar
EXPOSE 8083
ENTRYPOINT ["java", "-jar", "app.jar"]
