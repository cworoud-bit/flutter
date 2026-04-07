# Étape 1 : Compilation (Docker s'occupe de tout)
FROM maven:3.9.4-eclipse-temurin-17 AS build
WORKDIR /app

# On copie les fichiers nécessaires
COPY pom.xml .
COPY src ./src

# C'est ici que Docker fait le "package" lui-même
RUN mvn clean package -DskipTests

# Étape 2 : Exécution
FROM eclipse-temurin:17-jre-jammy
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]