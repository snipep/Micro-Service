FROM golang:1.26-alpine AS builder
WORKDIR /src
COPY go.mod ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /out/frontApp ./cmd/web

FROM alpine:3.23
RUN apk add --no-cache ca-certificates && adduser -S app
COPY --from=builder /out/frontApp /app/frontApp
COPY cmd/web/templates /cmd/web/templates
USER app
CMD ["/app/frontApp"]
