# Stage -1 - jar builder

# Maven image

FROM maven:3.8.3-openjdk-17 AS builder

# set working directory

WORKDIR /app

# Copy source code from local to container

COPY . /app

# Build te application and skip test cases

#Expose 8080

RUN mvn clean install -DskipTests=true

#ENTRYPOINT ["java", "-jar", "/expenseapp.jar"]

#--------------------------------------
# Stage 2 - app build
#--------------------------------------

FROM openjdk:17-alpine

WORKDIR /app

# copy the build from stage 1 (builder)

COPY --from=builder /app/target/*.jar /app/target/expenseapp.jar

# Expose application port

EXPOSE 8080

# Start the application

ENTRYPOINT ["java", "-jar", "/app/target/expenseapp.jar"]
