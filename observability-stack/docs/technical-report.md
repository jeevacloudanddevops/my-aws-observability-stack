# Technical Report – AWS Observability Stack

## 1. Architecture
The project provisions an AWS EKS cluster using Terraform.  
Worker nodes are configured with Ansible to install Docker and basic dependencies.  
Applications and observability stack are deployed on Kubernetes using manifests.  
- Web App: simple Node.js application exposed with LoadBalancer Service.  
- Observability: Fluentd (logs collector), Elasticsearch + Kibana (storage + visualization).

## 2. Security
- IAM roles and security groups follow least privilege (defined in Terraform modules).  
- SSH access restricted to my key pair.  
- Secrets and credentials are not hardcoded; they should be stored in AWS Secrets Manager or Kubernetes Secrets.  

## 3. CI/CD Pipeline
Jenkins pipeline automates the workflow:
1. Checkout source from GitHub.
2. Provision infra using Terraform.
3. Configure worker nodes with Ansible.
4. Deploy app and logging stack to Kubernetes.

This ensures repeatability and reduces manual steps.

## 4. Future Improvements
- Use Helm for cleaner Kubernetes deployments.
- Replace basic EFK with Amazon OpenSearch Service.
- Add automated scaling policies for web app and logging components.
- Implement monitoring with Prometheus + Grafana.

