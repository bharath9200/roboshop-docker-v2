FROM python:3.14-alpine AS builder
WORKDIR /app
COPY payment-v4/*txt .
RUN pip install --prefix=/install -r requirements.txt

FROM python:3.14-alpine
WORKDIR /app
EXPOSE 8080
RUN addgroup -S roboshop && adduser -S roboshop -G roboshop && \
    chown -R roboshop:roboshop /app
COPY payment-v4/*py .
COPY --from=builder /install /usr/local
USER roboshop
CMD ["gunicorn" , "--config" , "gunicorn.conf.py" , "--no-control-socket" , "payment:app"]