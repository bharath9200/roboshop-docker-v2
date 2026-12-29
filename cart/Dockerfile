FROM node:24.23.0-alpine3.24 AS builder
WORKDIR /app
COPY ./cart-v4/*json ./ 
COPY ./cart-v4/*js ./
RUN npm install

FROM node:24.23.0-alpine3.24 AS builder
WORKDIR /app
EXPOSE 8080
RUN addgroup -S roboshop && useradd -S roboshop -G roboshop && chown -R roboshop:roboshop /app
COPY --from=builder /app /app
USER roboshop
CMD ["node", "/app/server.js"]