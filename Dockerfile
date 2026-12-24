# Stage 1: Build the Go application
FROM golang:1.27.5-alpine3.25 AS builder

WORKDIR /app

COPY main.go .

RUN CGO_ENABLED=0 GOOS=linux go build -o webapp main.go

# Stage 2: Runtime image
FROM alpine:3.25.1

# Update installed Alpine packages
RUN apk upgrade --no-cache

WORKDIR /app

COPY --from=builder /app/webapp .

EXPOSE 8080

CMD ["./webapp"]
