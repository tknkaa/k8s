FROM golang:1.27 AS build
WORKDIR /src
COPY go.mod main.go ./
RUN CGO_ENABLED=0 go build -o /hello .

FROM gcr.io/distroless/static
COPY --from=build /hello /hello
EXPOSE 8000
ENTRYPOINT ["/hello"]
