# Docker Static Website Deployment on AWS EC2

## 1. Project Overview

This project demonstrates how to deploy a static E-Commerce website on an AWS EC2 Ubuntu server using Docker and Nginx.

The website is containerized using a custom Dockerfile and served through the Nginx web server.

## 2. Project Objectives

- Understand Docker and containerization.
- Create a custom Docker image using a Dockerfile.
- Run an Nginx container.
- Deploy a static website on AWS EC2.
- Configure Docker port mapping.
- Configure AWS Security Group inbound rules.
- Verify website files and HTTP responses.

## 3. Technologies Used

- AWS EC2
- Ubuntu Linux
- Docker
- Dockerfile
- Nginx
- HTML
- CSS
- JavaScript
- Git and GitHub

## 4. Architecture

GitHub Source Code
       |
       v
AWS EC2 (Ubuntu)
       |
       v
Docker Build
       |
       v
Docker Image (ecommerce-website:v1)
       |
       v
Docker Container (ecommerce-container)
       |
       v
Nginx Web Server (Port 80)
       |
       v
EC2 Public Port 8080
       |
       v
Live Website

## 5. Project Source

Original source repository:

https://github.com/rustamsinghpatel/Ecommerce-static-API

Deployment project repository:

https://github.com/rustamsinghpatel/docker-static-website-deployment

## 6. Dockerfile

The Dockerfile uses the official Nginx image.

It copies the HTML, CSS, JavaScript and image files into the Nginx default web directory.

```dockerfile
FROM nginx

COPY *.html /usr/share/nginx/html/
COPY images/ /usr/share/nginx/html/images/
COPY styles/ /usr/share/nginx/html/styles/
COPY scripts/ /usr/share/nginx/html/scripts/

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]


