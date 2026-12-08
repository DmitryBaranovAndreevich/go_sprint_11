FROM golang:1.25.3

WORKDIR /app

COPY go.mod go.sum ./

RUN go mod download -x

COPY *.go ./
COPY tracker.db ./

RUN CGO_ENABLED=0 go build -o /my_app

CMD ["/my_app"]
