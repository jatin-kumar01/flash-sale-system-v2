# Build stage
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app

# Root parent pom.xml aur common module copy karo
COPY pom.xml .
COPY common ./common

# order-service ka pom aur source copy karo
COPY order-service/pom.xml ./order-service/pom.xml
COPY order-service/src ./order-service/src

# 1. Parent POM install karo (-N = non-recursive)
RUN mvn -N install -DskipTests
# 2. common module install karo
RUN mvn -f common/pom.xml clean install -DskipTests
# 3. order-service build karo
RUN mvn -f order-service/pom.xml clean package -DskipTests

# Run stage
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
COPY --from=build /app/order-service/target/*.jar app.jar
EXPOSE 8084
ENTRYPOINT ["java", "-jar", "app.jar"]