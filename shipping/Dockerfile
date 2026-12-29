FROM maven:3.10.2-eclipse-temurin-25 AS builder
WORKDIR /app
COPY shipping-v4/pom.xml .
COPY shipping-v4/src ./src
RUN mvn clean package

FROM eclipse-temurin:25-jre-alpine
WORKDIR /app
EXPOSE 8080
RUN groupadd -r roboshop && useradd -r -g roboshop -s /sbin/nologin roboshop \
    && chown -R roboshop:roboshop /app
COPY --from=builder /app/target/shipping.jar shipping.jar
USER roboshop
CMD ["java", "-jar" , "shipping.jar"]