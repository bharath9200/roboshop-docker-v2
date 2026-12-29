FROM node:24.23.0
WORKDIR /app
COPY ./cart-v4/*json ./ 
COPY ./cart-v4/*js ./
RUN npm install
CMD ["node", "/app/server.js"]