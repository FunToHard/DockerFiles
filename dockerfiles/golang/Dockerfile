# ===================================================
# Stage 1: Build Static Go Binary
# ===================================================
FROM golang:1.23-alpine AS builder

WORKDIR /app

# Install security certificates, timezone data, and git
RUN apk add --no-cache ca-certificates tzdata git

# Create an unprivileged user for the scratch runtime
RUN adduser \
    --disabled-password \
    --gecos "" \
    --home "/nonexistent" \
    --shell "/sbin/nologin" \
    --no-create-home \
    --uid 10001 \
    appuser

# Copy dependency manifests for module caching
COPY go.mod go.sum* ./
RUN if [ -f go.mod ]; then go mod download -x; fi

# Copy source code
COPY . .

# Build static binary without CGO, strip symbols (-s -w) to shrink size
ENV CGO_ENABLED=0 \
    GOOS=linux \
    GOARCH=amd64

RUN go build \
    -ldflags="-s -w -extldflags '-static'" \
    -o /app/server .

# ===================================================
# Stage 2: Ultra-Minimal Scratch Runtime (< 15MB)
# ===================================================
FROM scratch

# Import system dependencies from builder
COPY --from=builder /usr/share/zoneinfo /usr/share/zoneinfo
COPY --from=builder /etc/ssl/certs/ca-certificates.crt /etc/ssl/certs/
COPY --from=builder /etc/passwd /etc/passwd

# Copy statically compiled binary
COPY --from=builder /app/server /server

# Use unprivileged user
USER 10001:10001

EXPOSE 8080

ENTRYPOINT ["/server"]
