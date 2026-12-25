FROM golang:1.26-alpine AS builder
WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /out/mailerApp ./cmd/api

FROM alpine:3.23
RUN apk add --no-cache ca-certificates && adduser -S app
COPY --from=builder /out/mailerApp /app/mailerApp
COPY templates /templates
USER app
CMD ["/app/mailerApp"]
