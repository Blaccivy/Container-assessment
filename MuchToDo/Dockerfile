# ---------------------------
# Stage 1: Build
# ---------------------------
FROM golang:1.25-alpine AS builder

# Install necessary build dependencies
RUN apk add --no-cache git ca-certificates bash build-base

# Set Go environment variables
ENV CGO_ENABLED=0 \
    GOOS=linux \
    GOARCH=amd64 \
    GOPATH=/go \
    PATH=$GOPATH/bin:$PATH

# Set working directory
WORKDIR /app

# Copy go.mod and go.sum first for caching dependencies
COPY go.mod go.sum ./

# Download dependencies (cached if unchanged)
RUN go mod download

# Copy source code
COPY ./cmd ./cmd
COPY ./internal ./internal

# Install swag
RUN go install github.com/swaggo/swag/cmd/swag@latest

# Generate swagger docs
RUN swag init -g cmd/api/main.go

# Build binary
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 \
    go build -o /app/bin/api ./cmd/api


# Build the application
RUN go build -o /app/bin/api ./cmd/api/main.go

# ---------------------------
# Stage 2: Final image
# ---------------------------
FROM alpine:3.18 AS final

# Create non-root user
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

# Set working directory
WORKDIR /app

# Copy binary from builder
COPY --from=builder /app/bin/api /app/api

# Set permissions
RUN chown appuser:appgroup /app/api
USER appuser

# Expose the application port
EXPOSE 8080

# Health check
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD wget --no-verbose --tries=1 --spider http://localhost:8080/health || exit 1

# Entrypoint
ENTRYPOINT ["/app/api"]
