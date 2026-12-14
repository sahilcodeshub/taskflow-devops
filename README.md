# TaskFlow - End-to-End DevOps Automation Project
Chaliye poore **TaskFlow End-to-End DevOps Portfolio** ke liye ek clean, interview-ready `README.md` banate hain aur saari untracked/modified files ko safely GitHub par commit & push karte hain (`.gitignore` verify karke taaki koi sensitive Terraform state ya `node_modules` commit na ho).

---

### Step 1: Root `README.md` Create Karein

Apne VS Code ya PowerShell se `C:\taskflow-devops\README.md` banayein (ya replace karein) aur ye complete content save karein:

* **Exact Path:** `C:\taskflow-devops\README.md`

```markdown
# TaskFlow — End-to-End DevOps Capstone Project

A production-grade, three-tier task management application engineered to demonstrate a complete modern DevOps lifecycle: **Containerization, CI/CD Automation, Infrastructure as Code (IaC), Configuration Management, Kubernetes Orchestration, and Real-Time Observability.**

---

## Architecture Overview

```text
                    +-------------------+
                    |   Developer Push  |
                    |   (GitHub Repo)   |
                    +---------+---------+
                              |
                              v
                    +-------------------+
                    |    Jenkins CI     |
                    |  Test -> Build -> |
                    |  Push to Registry |
                    +---------+---------+
                              |
                              v
                    +-------------------+
                    |    Docker Hub     |
                    | backend / frontend|
                    +---------+---------+
                              |
         +--------------------+--------------------+
         |                                         |
         v                                         v
+-----------------+                       +-----------------+
|  AWS EC2 Cloud  |                       |   Kubernetes    |
| Terraform IaC + |                       |   (Minikube)    |
| Ansible Config  |                       | 2x Replicas +   |
|                 |                       | MongoDB PVC     |
+--------+--------+                       +--------+--------+
         |                                         |
         +--------------------+--------------------+
                              |
                              v
                    +-------------------+
                    |   Observability   |
                    | Prometheus Scrape |
                    | Blackbox Probes + |
                    | Grafana Dashboard |
                    +-------------------+

```

---

## Tech Stack & DevOps Tooling

| Layer | Technology / Tool | Purpose |
| --- | --- | --- |
| **Frontend** | React, Vite, Nginx (Multi-stage Docker) | Responsive task management UI served via lightweight Nginx container |
| **Backend** | Node.js, Express, Mongoose, `prom-client` | RESTful API (`/api/tasks`), `/health` probe, and Prometheus `/metrics` endpoint |
| **Database** | MongoDB 7 | Persistent document store backed by Docker volumes & K8s PVCs |
| **CI/CD** | Jenkins (`Jenkinsfile`) | Automated unit testing, multi-stage Docker image builds, and Docker Hub publishing |
| **IaC** | Terraform (`terraform/`) | Declarative AWS EC2 (`t3.micro`), Key Pair, and Security Group provisioning |
| **Config Mgmt** | Ansible (`ansible/`) | Idempotent server configuration, Docker daemon setup, and container deployment |
| **Orchestration** | Kubernetes (`k8s/`) | Namespace isolation, ConfigMaps, PVC storage, self-healing Deployments, and Services |
| **Monitoring** | Prometheus, Blackbox Exporter, Grafana | Real-time API request/latency metrics, HTTP uptime probes, and dashboards |

---

## Repository Structure

```text
taskflow-devops/
├── backend/                  # Express API, Mongoose models, unit tests & /metrics instrumentation
│   ├── src/
│   └── Dockerfile
├── frontend/                 # React + Vite UI with multi-stage Nginx build
│   ├── src/
│   └── Dockerfile
├── terraform/                # AWS EC2, Key Pair, and Security Group HCL manifests
│   ├── providers.tf
│   ├── variables.tf
│   ├── main.tf
│   └── outputs.tf
├── ansible/                  # Agentless SSH server provisioning & container deployment playbooks
│   ├── ansible.cfg
│   ├── inventory.ini
│   └── deploy-taskflow.yml
├── k8s/                      # Declarative Kubernetes manifests
│   ├── 01-namespace.yaml
│   ├── 02-mongo.yaml
│   ├── 03-backend.yaml
│   └── 04-frontend.yaml
├── monitoring/               # Prometheus scrape targets & Grafana datasource provisioning
│   ├── prometheus.yml
│   └── grafana/provisioning/datasources/datasource.yml
├── docker-compose.monitoring.yml
├── Jenkinsfile
└── README.md

```

---

## Quick Start & Verification Guides

### 1. Local Full-Stack + Observability Stack (Docker Compose)

Launch the entire three-tier application alongside Prometheus, Blackbox Exporter, and Grafana:

```bash
docker compose -f docker-compose.monitoring.yml up -d --build

```

* **TaskFlow UI:** `http://localhost:3001`
* **Backend Health & Metrics:** `http://localhost:5000/health` | `http://localhost:5000/metrics`
* **Prometheus Targets:** `http://localhost:9090/targets`
* **Grafana UI:** `http://localhost:3000` (Default credentials: `admin` / `admin`)

### 2. Kubernetes Orchestration (Minikube)

Deploy isolated workloads with 2 backend replicas, 2 frontend replicas, readiness/liveness probes, and persistent MongoDB storage:

```bash
minikube start --driver=docker
kubectl apply -f k8s/
kubectl get all -n taskflow
minikube service taskflow-frontend -n taskflow --url

```

### 3. AWS Cloud Provisioning (Terraform)

Provision an AWS EC2 instance with automated Docker bootstrapping:

```bash
cd terraform
terraform init
terraform plan
terraform apply -auto-approve
# Clean up resources after verification:
terraform destroy -auto-approve

```

### 4. Configuration Management (Ansible)

Verify playbook syntax and deploy containers idempotently over SSH:

```bash
cd ansible
ansible-playbook -i inventory.ini deploy-taskflow.yml --syntax-check
ansible-playbook -i inventory.ini deploy-taskflow.yml

```

```

---
