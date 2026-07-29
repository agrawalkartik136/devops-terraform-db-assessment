# 🚀 End-to-End AWS ECS Fargate Deployment using Terraform

## 📌 Project Overview

This project demonstrates the deployment of a containerized application on **Amazon ECS Fargate** using **Terraform**. The infrastructure is fully modular and follows Infrastructure as Code (IaC) principles to provision networking, security, compute, logging, and load balancing resources on AWS.

The application is deployed behind an **Application Load Balancer (ALB)** and runs on **ECS Fargate** within private subnets. Terraform modules are used to keep the infrastructure reusable and maintainable.

---

## 🏗️ Architecture
```
                    Internet
                        │
                        ▼
            Application Load Balancer
                        │
                    Listener (HTTP)
                        │
                        ▼
                  Target Group
                        │
                        ▼
                  ECS Service
                        │
                        ▼
                ECS Fargate Task
                        │
                        ▼
              Docker Container (NGINX)

──────────────────────────────────────────

               AWS VPC

     Public Subnets
     ├──────────────┐
     │              │
 Internet Gateway   │
                    │
             Application Load Balancer

     Private Subnets
     ├──────────────┐
     │              │
   ECS Fargate Tasks
     │
 CloudWatch Logs

 NAT Gateway
 IAM Roles
 Security Groups
```

---

## 🛠️ Tech Stack

* **Cloud:** AWS
* **Infrastructure as Code:** Terraform
* **Containerization:** Docker
* **Container Orchestration:** Amazon ECS (Fargate)
* **Load Balancing:** Application Load Balancer (ALB)
* **Networking:** VPC, Public & Private Subnets, NAT Gateway, Internet Gateway
* **Monitoring:** Amazon CloudWatch Logs
* **Version Control:** Git & GitHub

---

## 📂 Project Structure

```
.
├── .github/
│   └── workflows/
├── infra/
│   ├── envs/
│   │   └── dev/
│   └── modules/
│       ├── ecs/
│       └── network/
├── screenshots/
├── docker-compose.yml
├── README.md
└── .gitignore
```

---

## ☁️ AWS Resources Provisioned

### Networking

* Custom VPC
* Public Subnets
* Private Subnets
* Internet Gateway
* NAT Gateway
* Route Tables
* Route Table Associations

### Security

* Application Load Balancer Security Group
* ECS Security Group
* IAM Execution Role

### Compute

* ECS Cluster
* ECS Task Definition
* ECS Service
* AWS Fargate

### Load Balancing

* Application Load Balancer
* Target Group
* Listener

### Monitoring

* CloudWatch Log Group

---

## 🚀 Deployment Workflow

1. Clone the repository

```bash
git clone <repository-url>
cd devops-assessment
```

2. Initialize Terraform

```bash
cd infra/envs/dev
terraform init
```

3. Validate the configuration

```bash
terraform validate
```

4. Review the execution plan

```bash
terraform plan
```

5. Deploy the infrastructure

```bash
terraform apply
```

6. Access the application using the Application Load Balancer DNS name.

---

## 📸 Screenshots

### Running Application

![Running Application](screenshots/nginx-homepage.png)

### ECS Cluster

![ECS Cluster](screenshots/ecs-cluster.png)

### ECS Service

![ECS Service](screenshots/ecs-service.png)

### Target Group

![Target Group](screenshots/target-group.png)

### Application Load Balancer

![Application Load Balancer](screenshots/load-balancer.png)

---

## 📈 Key Features

* Modular Terraform architecture
* Infrastructure as Code (IaC)
* Secure networking with private ECS tasks
* Internet-facing Application Load Balancer
* Containerized deployment on ECS Fargate
* CloudWatch logging
* Reusable Terraform modules
* Environment-based infrastructure layout

---

## 👨‍💻 Author

**Kartik Agrawal**

DevOps | Cloud | AWS | Docker | Kubernetes | Terraform

---
