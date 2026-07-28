# 🚀 DevOps AWS eCommerce Deployment on Amazon EKS using Terraform

## 📖 Overview

This project demonstrates an end-to-end deployment of a containerized eCommerce application on **Amazon Elastic Kubernetes Service (EKS)**. The AWS infrastructure is provisioned using **Terraform**, while the application is deployed and managed using **Kubernetes**.

The primary objective of this project was to gain practical experience with Infrastructure as Code (IaC), Kubernetes orchestration, and deploying applications on AWS in a production-like environment.

---

## 🏗️ Architecture

```
Developer
    │
    ▼
GitHub Repository
    │
    ▼
Terraform
    │
    ▼
AWS Infrastructure
├── VPC
├── Public & Private Subnets
├── Internet Gateway
├── Security Groups
├── IAM Roles
└── Amazon EKS Cluster
         │
         ▼
Kubernetes
├── Deployment
├── Service
└── Pods
         │
         ▼
eCommerce Application
         │
         ▼
Amazon RDS (MySQL)
```

---

## ✨ Features

* Provisioned AWS infrastructure using Terraform
* Deployed a Kubernetes cluster on Amazon EKS
* Containerized the application using Docker
* Managed application deployment with Kubernetes
* Configured Amazon RDS (MySQL) as the backend database
* Connected EKS workloads securely with the RDS instance
* Exposed the application using a Kubernetes LoadBalancer Service
* Designed the infrastructure following DevOps best practices

---

## 🛠️ Tech Stack

| Category                | Technologies                  |
| ----------------------- | ----------------------------- |
| Cloud                   | AWS                           |
| Infrastructure as Code  | Terraform                     |
| Containerization        | Docker                        |
| Container Orchestration | Kubernetes, Amazon EKS        |
| Database                | Amazon RDS (MySQL)            |
| Networking              | VPC, Subnets, Security Groups |
| Tools                   | AWS CLI, kubectl, Git         |

---

## 🗄️ Database

The application uses **Amazon RDS (MySQL)** as its backend database.

The RDS instance was configured manually through the AWS Management Console. Establishing communication between Amazon EKS and RDS involved configuring networking and security settings, including Security Groups, VPC connectivity, and updating the application's database connection details with the RDS endpoint.

This helped me understand how Kubernetes applications securely communicate with managed AWS database services.

---

## 📂 Project Structure

```text
.
├── terraform/
│   ├── VPC Configuration
│   ├── EKS Cluster
│   ├── IAM Roles
│   └── Networking
│
├── kubernetes/
│   ├── deployment.yaml
│   ├── service.yaml
│   └── ingress.yaml
│
├── Dockerfile
├── README.md
└── Application Source
```

---

## 🚀 Deployment

Clone the repository:

```bash
git clone https://github.com/prdps/DevOps-AWS-eCommerse-Deployment-k8s-TF.git
cd DevOps-AWS-eCommerse-Deployment-k8s-TF
```

Provision AWS infrastructure:

```bash
terraform init
terraform plan
terraform apply
```

Configure kubectl:

```bash
aws eks update-kubeconfig --region <region> --name <cluster-name>
```

Deploy the application:

```bash
kubectl apply -f kubernetes/
```

Verify deployment:

```bash
kubectl get nodes
kubectl get pods
kubectl get svc
```

---

## 📚 What I Learned

This project gave me practical experience in provisioning cloud infrastructure with Terraform, deploying applications on Amazon EKS, configuring Kubernetes resources, and integrating a managed Amazon RDS database. It also strengthened my understanding of AWS networking, security groups, and the importance of Infrastructure as Code in modern DevOps workflows.

---

## 🔮 Future Enhancements

* Automate Amazon RDS provisioning using Terraform
* Implement CI/CD using GitHub Actions or Jenkins
* Push Docker images to Amazon ECR
* Deploy applications using Helm Charts
* Add monitoring with Prometheus and Grafana
* Implement Horizontal Pod Autoscaling (HPA)

---

## 👨‍💻 Author

**Pradeep S**

DevOps Engineer | AWS | Terraform | Kubernetes | Docker

