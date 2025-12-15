FROM eclipse-temurin:17-jre-alpine

WORKDIR /app

COPY target/hackatontrack2-0.0.1-SNAPSHOT.jar app.jar

EXPOSE 8090

ENV PORT=8090

ENTRYPOINT ["java", "-jar", "app.jar"]