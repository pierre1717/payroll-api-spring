FROM maven:3.9.0-eclipse-temurin-17 AS build
COPY . /app
WORKDIR /app
RUN mvn clean package -DskipTests

FROM eclipse-temurin:17-jdk
COPY --from=build /app/target/payroll-api-spring-1.0.0.jar /app/payroll-api-spring.jar
EXPOSE 8080
ENTRYPOINT ["java","-jar","/app/payroll-api-spring.jar"]
