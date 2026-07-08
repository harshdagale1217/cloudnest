# ---------- Stage 1: Build ----------
FROM golang:1.24 AS base

WORKDIR /app

COPY go.mod ./
RUN go mod download

COPY . .

RUN CGO_ENABLED=0 GOOS=linux go build -o main .

# ---------- Stage 2: Distroless runtime ----------
FROM gcr.io/distroless/static-debian12

WORKDIR /

COPY --from=base /app/main /main
COPY --from=base /app/static /static

EXPOSE 8080

CMD ["/main"]
