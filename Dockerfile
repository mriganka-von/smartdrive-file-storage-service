# Use an official OpenJDK runtime as a parent image
FROM eclipse-temurin:17-jdk-jammy

# Set the working directory inside the container
WORKDIR /app

# Copy the build output (the JAR file) into the container
COPY build/libs/*.jar app.jar

# Make port 8081 available to the world outside this container
EXPOSE 8081

# Run the JAR file when the container launches
ENTRYPOINT ["java", "-jar", "app.jar"]