# DevOps Pipeline Sample: Terraform + Docker + Jenkins + Kubernetes (EKS)

A hands-on project that provisions a Kubernetes cluster with **Terraform (AWS EKS)**, packages a **Flask** web app with **Docker**, automates CI/CD with **Jenkins**, and deploys to **Kubernetes**.

> ⚠️ Costs: EKS + VPC resources incur cloud charges. Use a small node group and destroy with `terraform destroy` when you're done.

## Quick Start (High-Level)
1. **Clone** this repo and set env vars:
   ```bash
   export DOCKERHUB_USERNAME=your_dockerhub_username
   export APP_NAME=flask-hello
   ```
2. **Build & run locally with Docker**:
   ```bash
   docker build -t $APP_NAME:local ./app
   docker run -p 5000:5000 $APP_NAME:local
   ```
   Visit http://localhost:5000
3. **Provision EKS with Terraform** (in `terraform/`):
   ```bash
   cd terraform
   terraform init
   terraform apply -auto-approve
   aws eks update-kubeconfig --name $(terraform output -raw cluster_name) --region $(terraform output -raw region)
   ```
4. **Deploy to Kubernetes**:
   ```bash
   kubectl apply -f ../k8s/namespace.yaml
   kubectl apply -f ../k8s/deployment.yaml
   kubectl apply -f ../k8s/service.yaml
   ```
   Get the public address:
   ```bash
   kubectl get svc -n devops-demo
   ```
5. **Set up Jenkins** and create a Pipeline using `jenkins/Jenkinsfile`.
   - Add these Jenkins credentials:
     - **dockerhub-credentials** (Username/Password for Docker Hub)
     - **aws-credentials** (Access key ID/Secret access key with EKS permissions) — or configure Jenkins node with AWS CLI profile.
   - Configure the Jenkins agent to have **docker**, **kubectl**, and **awscli** available.

6. **Cleanup**:
   ```bash
   cd terraform
   terraform destroy
   ```

## Repo Structure
```
app/        # Flask app + Dockerfile
k8s/        # Kubernetes manifests (namespace, deployment, service)
jenkins/    # Jenkinsfile for CI/CD
terraform/  # Terraform code for AWS EKS
scripts/    # Helper scripts
```

---

## What You Practice
- **Terraform**: EKS, VPC, node group
- **Docker**: Build and push images
- **Jenkins**: Build/Test/Push/Deploy pipeline
- **Kubernetes**: Deployments, Services, rollouts, scaling

---

## Notes
- You can swap the cloud to GCP/Azure later; only Terraform code changes.
- For private clusters or corporate networks, adjust the Service type from `LoadBalancer` to `ClusterIP` and use an Ingress controller.
