#!/bin/bash

apt update -y
apt install docker.io -y

systemctl start docker
systemctl enable docker

docker pull swetarudy/user-service:v1
docker pull swetarudy/product-service:v1
docker pull swetarudy/cart-service:v1
docker pull swetarudy/order-service:v1

docker run -d -p 3001:3001 --name user-service swetarudy/user-service:v1

docker run -d -p 3002:3002 --name product-service swetarudy/product-service:v1

docker run -d -p 3003:3003 --name cart-service swetarudy/cart-service:v1

docker run -d -p 3004:3004 --name order-service swetarudy/order-service:v1