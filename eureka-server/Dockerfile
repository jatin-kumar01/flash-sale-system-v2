# Build stage
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app

# Root parent pom.xml copy karo
COPY pom.xml .
# Eureka server ka pom aur source copy karo
COPY eureka-server/pom.xml ./eureka-server/pom.xml
COPY eureka-server/src ./eureka-server/src

# Sirf eureka-server ko parent pom ke saath build karo
RUN mvn -f eureka-server/pom.xml clean package -DskipTests

# Run stage
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
COPY --from=build /app/eureka-server/target/*.jar app.jar
EXPOSE 8761
ENTRYPOINT ["java", "-jar", "app.jar"]