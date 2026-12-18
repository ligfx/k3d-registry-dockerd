FROM golang:1.27.5-alpine3.25 AS build-stage
WORKDIR /app
COPY . .
RUN go build

FROM alpine:3.25.1
COPY --from=build-stage /app/k3d-registry-dockerd /usr/bin/k3d-registry-dockerd
EXPOSE 5000
CMD ["k3d-registry-dockerd"]
HEALTHCHECK CMD wget -q http://localhost:5000/v2/ || exit 1
