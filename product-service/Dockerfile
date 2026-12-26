# Build stage
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app

# Root parent pom.xml aur common module copy karo
COPY pom.xml .
COPY common ./common

# product-service ka pom aur source copy karo
COPY product-service/pom.xml ./product-service/pom.xml
COPY product-service/src ./product-service/src

# 1. Parent POM install karo (-N = non-recursive)
RUN mvn -N install -DskipTests
# 2. common module install karo
RUN mvn -f common/pom.xml clean install -DskipTests
# 3. product-service build karo
RUN mvn -f product-service/pom.xml clean package -DskipTests

# Run stage
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
COPY --from=build /app/product-service/target/*.jar app.jar
EXPOSE 8082
ENTRYPOINT ["java", "-jar", "app.jar"]