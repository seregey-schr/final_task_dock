FROM golang:1.23-alpine AS build
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN go build -o tracker main.go parcel.go

FROM alpine:latest
RUN apk add --no-cache sqlite
COPY --from=build /app/tracker /tracker
COPY --from=build /app/tracker.db /tracker.db
WORKDIR /
CMD ["/tracker"]
