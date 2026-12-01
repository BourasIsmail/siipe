# --- Build stage ---
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /build

# Cache dependencies separately from source so a source-only change doesn't
# re-download the whole repository.
COPY pom.xml .
RUN mvn -q -B dependency:go-offline

COPY src ./src
RUN mvn -q -B clean package -DskipTests

# --- Runtime stage ---
FROM eclipse-temurin:17-jre-jammy
WORKDIR /app

RUN groupadd -r siipe && useradd -r -g siipe siipe
RUN mkdir -p /app/uploads && chown -R siipe:siipe /app
USER siipe

COPY --from=build /build/target/siipe-backend-*.jar app.jar

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
