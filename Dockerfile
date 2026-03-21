# -----------------------------
# Stage 1: Build Environment
# -----------------------------
    FROM maven:3.9.6-eclipse-temurin-21-alpine AS build

    WORKDIR /app
    
    # Copy project files
    COPY pom.xml .
    COPY src ./src
    COPY Makefile .
    
    # Install dependencies (skip tests for speed)
    RUN mvn clean install -DskipTests
    
    
    # -----------------------------
    # Stage 2: Runtime Environment
    # -----------------------------
    FROM eclipse-temurin:21-jdk-alpine
    
    WORKDIR /app
    
    # Copy built project from build stage
    COPY --from=build /app .
    
    # Default command: run tests
    CMD ["mvn", "test"]