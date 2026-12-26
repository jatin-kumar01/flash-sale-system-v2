# Build stage
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app

# Root parent pom.xml aur common module copy karo
COPY pom.xml .
COPY common ./common

# auth-service ka pom aur source copy karo
COPY auth-service/pom.xml ./auth-service/pom.xml
COPY auth-service/src ./auth-service/src

# 1. Parent POM install karo (-N = non-recursive)
RUN mvn -N install -DskipTests
# 2. common module install karo
RUN mvn -f common/pom.xml clean install -DskipTests
# 3. auth-service build karo
RUN mvn -f auth-service/pom.xml clean package -DskipTests

# Run stage
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
COPY --from=build /app/auth-service/target/*.jar app.jar
EXPOSE 8081
ENTRYPOINT ["java", "-jar", "app.jar"]