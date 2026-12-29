FROM node:24.23.0-alpine3.24 AS builder
WORKDIR /app
COPY ./cart-v4/*json ./ 
COPY ./cart-v4/*js ./
RUN npm install

FROM node:24.23.0-alpine3.24
WORKDIR /app
EXPOSE 8080
RUN groupadd -r roboshop && useradd -r -g roboshop -s /sbin/nologin roboshop \
    && chown -R roboshop:roboshop /app
COPY --from=builder /app /app
USER roboshop
CMD ["node", "/app/server.js"]