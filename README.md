# E-Commerce Microservices Application : E-Commerce Microservices Deployment using Terraform, Docker & AWS

Deployed a full-stack microservices-based e-commerce application on AWS using Terraform, Docker, and MongoDB Atlas, automating infrastructure provisioning and container deployment on EC2.

## 📌 Project Overview

This project demonstrates a complete **DevOps pipeline** to deploy a **multi-service Node.js e-commerce application** using:

- Terraform (Infrastructure as Code)
- AWS EC2 (Cloud Infrastructure)
- Docker (Containerization)
- Git & GitHub (Version Control)
- MongoDB Atlas (Database)
- Nginx-ready microservices architecture

The application consists of **4 backend microservices** and is deployed on AWS using automated infrastructure provisioning.

## 🏗️ Architecture

### 🔷 System Architecture



               ┌────────────────────┐
               │      User Browser   │
               └─────────┬──────────┘
                         │
                         ▼
              ┌──────────────────────┐
              │   AWS EC2 Instance   │
              │ (Terraform Created)  │
              └─────────┬────────────┘
                        │
    ┌───────────────────┼───────────────────┐
    ▼                   ▼                   ▼
    ┌─────────────┐ ┌─────────────┐ ┌─────────────┐
│ User Service│ │ Product Svc │ │ Cart Service│
│ :3001 │ │ :3002 │ │ :3003 │
└──────┬──────┘ └──────┬──────┘ └──────┬──────┘
│ │ │
└──────────┬──────┴──────┬─────────┘
▼ ▼
┌────────────────────────┐
│ Order Service :3004 │
└────────────────────────┘
│
▼
┌────────────────────────┐
│ MongoDB Atlas Cloud │
└────────────────────────┘


### Infrastructure
- Terraform
- AWS (EC2, VPC, Subnet, IGW, Route Table, Security Groups)

### Containerization
- Docker
- DockerHub

### Backend
- Node.js
- Express.js
- MongoDB (Mongoose)

### Cloud Database
- MongoDB Atlas

### DevOps Tools
- Git
- GitHub

## Features

✔ Automated AWS infrastructure provisioning  
✔ Multi-container microservices architecture  
✔ Auto Docker deployment via EC2 user-data script  
✔ Secure MongoDB Atlas integration  
✔ Public IP-based service access  
✔ Scalable cloud-ready setup  

---

## Microservices

| Service | Port | Description |
|--------|------|-------------|
| User Service | 3001 | Authentication & user management |
| Product Service | 3002 | Product catalog |
| Cart Service | 3003 | Shopping cart |
| Order Service | 3004 | Order processing |

---

## Terraform Infrastructure

Terraform provisions:

- VPC
- Public Subnet
- Internet Gateway
- Route Table
- Security Group
- EC2 Instance (Ubuntu)

---

## Deployment Steps

### Clone repository
(https://github.com/AtharvaAI/E-CommerceStore)
cd terraform

Initialize Terraform > terraform init
Deploy infrastructure > terraform apply
Access EC2 instance > ssh -i key.pem ubuntu@<public-ip>
Verify containers > docker ps

### Service Endpoints

Replace <EC2_PUBLIC_IP>:

User Service → http://<EC2_PUBLIC_IP>:3001/health
Product Service → http://<EC2_PUBLIC_IP>:3002/health
Cart Service → http://<EC2_PUBLIC_IP>:3003/health
Order Service → http://<EC2_PUBLIC_IP>:3004/health

### Key Learnings
1) Infrastructure as Code using Terraform
2) Cloud networking (VPC, Subnets, IGW)
3) Docker container lifecycle on EC2
4) Microservices deployment strategy
5) Debugging real-world DevOps failures
6) Git history cleanup & repository hygiene

### Security Notes
.terraform/ is excluded via .gitignore
Terraform state files are NOT committed
MongoDB credentials managed via environment variables

### FINAL RESULT (NOW WE HAVE)

1) Production-style DevOps project
2) Cloud-deployed microservices
3) Infrastructure as Code (Terraform)
4) Portfolio-ready GitHub repo
5) Interview-ready architecture understanding

## Screenshots:

### Docker image push

<img width="940" height="329" alt="image" src="https://github.com/user-attachments/assets/12908316-8767-41be-8a38-85f74ebf880f" />
<img width="940" height="366" alt="image" src="https://github.com/user-attachments/assets/bdc6cb00-3283-487c-ad7c-1154b6b81030" />
<img width="940" height="376" alt="image" src="https://github.com/user-attachments/assets/bd293764-fa8c-424c-9142-4c1a9db511fc" />
<img width="940" height="355" alt="image" src="https://github.com/user-attachments/assets/96cc69ca-da6c-45c6-a3c6-b1abd134f564" />

### Instance created via terraform:

<img width="891" height="678" alt="image" src="https://github.com/user-attachments/assets/cbfa61e1-fbba-4ac3-afd5-74dd66c563c6" />

<img width="940" height="503" alt="image" src="https://github.com/user-attachments/assets/1d2d5249-bec1-4759-a36f-94672b8161f0" />

<img width="1883" height="987" alt="image" src="https://github.com/user-attachments/assets/fe8e8888-4c9a-468d-a424-f5b7b3125402" />


### Docker Desktop image:
<img width="1393" height="638" alt="image" src="https://github.com/user-attachments/assets/0b0f1a4a-75e5-47d5-8ce2-0e1738bb456f" />

### Docker Hub image:
<img width="1867" height="647" alt="image" src="https://github.com/user-attachments/assets/ebd1e29d-5149-48a9-a5c7-5b13582235a4" />

### Services running on assigned ports:

<img width="826" height="169" alt="image" src="https://github.com/user-attachments/assets/a7abc19e-9389-47af-8de0-4a0396478e0f" />

<img width="788" height="165" alt="image" src="https://github.com/user-attachments/assets/f9bde4e2-e307-46dc-8cd2-ac8027280b35" />

<img width="656" height="159" alt="image" src="https://github.com/user-attachments/assets/624d9fff-f2a6-480b-b6e6-368f0ac35f7a" />

<img width="729" height="163" alt="image" src="https://github.com/user-attachments/assets/29628d6d-9c65-4b0e-9de4-236aa0b86ec3" />

<img width="940" height="206" alt="image" src="https://github.com/user-attachments/assets/6253360b-d31a-419d-af8c-420aab838a17" />

### Screenshot for terminating instance as a part of project:
<img width="1888" height="1026" alt="image" src="https://github.com/user-attachments/assets/37efc633-5e86-4932-aaa2-f636bdc15e01" />

<img width="1885" height="971" alt="image" src="https://github.com/user-attachments/assets/246a9659-24b1-4c85-9255-f6db91ef4f3a" />


