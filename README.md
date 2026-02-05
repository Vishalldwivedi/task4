# 🚀 Terraform – AWS Private EC2 + Strapi Deployment

This project provisions a secure AWS infrastructure using **Terraform modules** to deploy a **Strapi application** running inside Docker on a **private EC2 instance**, accessible through an **Application Load Balancer (ALB)** in a public subnet.

---

## ✅ Architecture Overview

* **VPC** with public & private subnets
* **Internet Gateway (IGW)** for public access
* **NAT Gateway** for outbound internet from private subnet
* **Private EC2 instance** (no public IP)
* **Docker installed via user_data**
* **Strapi running inside Docker container**
* **Application Load Balancer (ALB)** in public subnet
* **Security Groups** for controlled access
* **AWS Key Pair managed via Terraform**
* **Environment variables handled using terraform.tfvars**

```
Internet
   |
ALB (Public Subnet)
   |
Private EC2 (Docker + Strapi)
   |
NAT Gateway → Internet
```

---

## 📁 Repository Structure

```
terraform-strapi-aws/
│
├── main.tf
├── variables.tf
├── terraform.tfvars
├── outputs.tf
│
└── modules/
   ├── vpc/
   ├── keypair/
   ├── security-group/
   ├── ec2/
   └── alb/
```

---

## 🛠️ Prerequisites

* AWS CLI configured (`aws configure`)
* Terraform installed (v1.5+ recommended)
* SSH key pair created locally:

```bash
ssh-keygen -t rsa -b 2048 -f ~/.ssh/strapi
```

Then reference `~/.ssh/strapi.pub` in **terraform.tfvars**.

---

## ▶️ How to Deploy

```bash
terraform init
terraform plan
terraform apply -auto-approve
```

After deployment completes, Terraform will output:

```bash
alb_dns = "<your-load-balancer-dns>"
```

Open in browser:

```
http://<ALB-DNS>
```

You should see **Strapi running successfully** 🎉

---

## ⚙️ terraform.tfvars (example)

```hcl
region = "ap-south-1"

vpc_cidr = "10.0.0.0/16"

public_subnets = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnets = ["10.0.3.0/24", "10.0.4.0/24"]

ami = "ami-0e1d30f2c40c4c701"   # Ubuntu 22.04 (ap-south-1)
instance_type = "t3.micro"

key_name = "strapi-key"
public_key_path = "~/.ssh/strapi.pub"
```

---

## 🔐 Security

* EC2 is **private** (no public IP)
* Access only via ALB on port **80**
* Outbound internet works via **NAT Gateway**
* SSH access requires the managed key pair

---

## 📌 Outputs

* `alb_dns` → URL to access Strapi application

---

## 👨‍💻 Author

Vishal Dwivedi , vdwivedi0109@gmail.com
DevOps Engineer | Cloud | Java Microservices

---

loom link -> https://www.loom.com/share/7e956a61dd7f4cf2b6d74d52dab29319
