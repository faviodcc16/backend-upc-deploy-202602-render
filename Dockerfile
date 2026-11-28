
# Compilación con Java 25
FROM maven:3.9-eclipse-temurin-25 AS build

WORKDIR /app

COPY pom.xml .
RUN mvn dependency:go-offline -B

COPY src ./src
RUN java -version && mvn -version && mvn clean package -DskipTests

# Ejecución con Java 25
FROM eclipse-temurin:25-jre

WORKDIR /app

COPY --from=build /app/target/*.jar app.jar

EXPOSE 8091

CMD ["java", "-jar", "app.jar"]
