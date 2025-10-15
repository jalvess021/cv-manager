FROM golang:1.25-alpine

WORKDIR /app

COPY go.mod go.sum ./
RUN go mod tidy

COPY . .

CMD ["tail", "-f", "/dev/null"]
