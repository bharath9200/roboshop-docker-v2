FROM node:24.23.0-alpine3.24 AS builder
WORKDIR /app
COPY *json ./ 
COPY *js ./
RUN npm install

FROM FROM node:24.23.0-alpine3.24
WORKDIR /app
RUN addgroup -S roboshop && adduser -S roboshop -G roboshop && \
    chown -R roboshop:roboshop /app
COPY --from=builder /app /app
USER roboshop
CMD ["node", "/app/server.js"]