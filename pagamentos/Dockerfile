ARG BUILDPLATFORM=linux/amd64
FROM --platform=${BUILDPLATFORM} maven:3.8.8-eclipse-temurin-17 AS builder
WORKDIR /workspace
COPY pom.xml ./
COPY src ./src
RUN mvn -B -Dmaven.repo.local=/root/.m2/repository clean package -DskipTests

FROM eclipse-temurin:17-jre-alpine
RUN addgroup -S appgroup && adduser -S appuser -G appgroup
WORKDIR /opt/app
COPY --from=builder /workspace/target/*.jar app.jar
RUN chown appuser:appgroup app.jar
USER appuser
EXPOSE 8080
ENV JAVA_OPTS="-Xms256m -Xmx512m -Djava.security.egd=file:/dev/./urandom"
HEALTHCHECK --interval=30s --timeout=5s CMD wget -qO- --no-check-certificate http://localhost:8080/actuator/health || exit 1
ENTRYPOINT ["/bin/sh","-c","exec java $JAVA_OPTS -jar /opt/app/app.jar"]
