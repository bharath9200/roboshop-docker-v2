FROM maven:3.10.2-eclipse-temurin-25 from builder
WORKDIR /app
COPY shipping-v4/pom.xml .
COPY shipping-v4/src ./src
RUN mvn clean package

FROM eclipse-temurin:25-jre-alpine
WORKDIR /app
EXPOSE 8080
RUN addgroup -S roboshop && useradd -S roboshop -G roboshop && chown -R roboshop:roboshop /app
COPY --from=builder /app/target/shipping.jar shipping.jar
USER roboshop
CMD ["java", "-jar" , "shipping.jar"]