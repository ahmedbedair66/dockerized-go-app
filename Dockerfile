# 1. Update the version to 1.25 to match your go.mod
FROM golang:1.25-alpine

WORKDIR /app

COPY go.mod ./

RUN go mod download

COPY . .

RUN go build -o main .

EXPOSE 8080

CMD ["./main"]