# AWS DevOps CI/CD Project

![CI Pipeline](https://github.com/Rprog-06/DevOps-Project-1/actions/workflows/ci.yml/badge.svg)

An end-to-end DevOps project demonstrating Infrastructure as Code,
containerization, continuous integration, secure cloud authentication,
and automated application deployment on AWS.

## Project Overview

This project provisions AWS infrastructure using Terraform,
containerizes a Node.js application using Docker, and implements
a CI/CD pipeline using GitHub Actions.

The application is deployed to AWS EC2 through AWS Systems Manager
using temporary OIDC credentials, without permanent AWS access keys
or inbound SSH access.

## Architecture

```mermaid
flowchart TD
    A[Developer] --> B[GitHub Repository]
    B --> C[GitHub Actions CI]
    C --> D[Docker Build]
    D --> E[Application Health Test]
    E --> F[GitHub Container Registry]

    B --> G[Manual CD Workflow]
    G --> H[GitHub OIDC]
    H --> I[AWS IAM Role]
    I --> J[AWS Systems Manager]
    J --> K[AWS EC2]

    F -->|Pull Docker Image| K
    K --> L[Docker Container]
    L --> M[Node.js Express Application]
    M --> N[Health Verification]

    O[Terraform] --> P[AWS Infrastructure]
    P --> K
    P --> I
    P --> Q[Security Group]
    P --> R[EC2 Instance Profile]
```

## Technology Stack

| Technology | Purpose |
|---|---|
| Node.js and Express | Backend REST API |
| Docker | Application containerization |
| Terraform | Infrastructure as Code |
| AWS EC2 | Application hosting |
| AWS IAM | Access management |
| AWS SSM | Secure remote deployment |
| GitHub Actions | CI/CD automation |
| GHCR | Docker image registry |
| OIDC | Temporary AWS authentication |
| Amazon Linux 2023 | Server operating system |

## Key Features

- Infrastructure provisioning using Terraform.
- Automated Docker image builds.
- Automated application health testing.
- Commit SHA-based Docker image versioning.
- Docker image publishing to GHCR.
- Manually triggered continuous deployment.
- Secure AWS authentication using OIDC.
- Remote deployment through AWS Systems Manager.
- Non-root Docker container execution.
- Encrypted EBS storage.
- EC2 instance metadata protection using IMDSv2.
- Terraform lifecycle protection against accidental destruction.
- Controlled EC2 usage to minimize cloud costs.

## Repository Structure

```text
DevOps-Project-1/
├── .github/
│   └── workflows/
│       ├── ci.yml
│       └── cd.yml
├── app/
│   ├── server.js
│   ├── package.json
│   ├── package-lock.json
│   ├── Dockerfile
│   └── .dockerignore
├── terraform/
│   ├── main.tf
│   ├── providers.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── versions.tf
│   ├── data.tf
│   ├── iam.tf
│   ├── github_oidc.tf
│   └── user_data.sh
├── .gitignore
└── README.md
```

## Application Endpoints

| Method | Endpoint | Description |
|---|---|---|
| GET | / | Application status |
| GET | /health | Application health and uptime |
| GET | /info | Runtime and environment information |

## Run Locally

Prerequisites:

- Docker
- Git

```bash
git clone https://github.com/Rprog-06/DevOps-Project-1.git
cd DevOps-Project-1

docker build -t devops-node-app ./app

docker run --rm -d \
  --name devops-node-app \
  -p 127.0.0.1:3000:3000 \
  devops-node-app

curl http://localhost:3000/health
```

Stop the local container:

```bash
docker stop devops-node-app
```

## Continuous Integration

The CI pipeline performs the following operations:

1. Checks out the source code.
2. Builds the Docker image.
3. Starts a temporary application container.
4. Tests the application health endpoint.
5. Collects container logs.
6. Removes the temporary container.
7. Publishes successful main-branch builds to GHCR.

Images are tagged with both the commit SHA and latest.

## Continuous Deployment

Deployment is manually triggered through GitHub Actions.

The workflow:

1. Authenticates with AWS using OIDC.
2. Assumes a restricted IAM deployment role.
3. Verifies AWS identity.
4. Sends a deployment command using AWS SSM.
5. Pulls the selected Docker image from GHCR.
6. Replaces the application container.
7. Verifies the application health endpoint.
8. Retrieves deployment execution results.

The EC2 instance must be running and registered as online in SSM.

## Infrastructure Configuration

- AWS Region: ap-southeast-2
- Instance Type: t3.micro
- Operating System: Amazon Linux 2023
- Storage: 8 GB encrypted gp3 EBS
- Networking: Existing default VPC and subnet
- Inbound security group rules: None
- Deployment mechanism: AWS Systems Manager
- Infrastructure management: Terraform

The AMI is pinned to a specific version to prevent unexpected
EC2 replacement. Future AMI upgrades require deliberate review.

## Terraform Validation

```bash
cd terraform
terraform init
terraform fmt -check
terraform validate
terraform plan
```

Review all planned changes before applying them.

AWS infrastructure creation and operation may incur charges.
The configuration includes an EC2 destruction protection guard.
The pinned AMI and OIDC trust configuration are specific to this
project and must be reviewed before reuse in another environment.

## Security Practices

- No permanent AWS access keys stored in GitHub.
- OIDC trust restricted to the intended repository and main branch.
- Deployment permissions restricted to the project EC2 instance
  and the required SSM document.
- No inbound SSH or application port exposed.
- Application port bound to the EC2 loopback interface.
- Non-root application container.
- Terraform state and saved plans excluded from Git.
- Sensitive file patterns excluded from Docker build context.
- Encrypted root storage and IMDSv2 enforcement.

## Troubleshooting and Engineering Decisions

### OIDC Authentication Failure

GitHub Actions initially failed to assume the AWS IAM role.

The actual GitHub OIDC subject included immutable owner and
repository IDs, while the IAM trust policy expected the older
repository-name-only format.

The issue was diagnosed by inspecting selected OIDC claims
without exposing the raw token. The Terraform-managed IAM
trust policy was corrected, and authentication was verified.

### Unexpected EC2 Replacement

Terraform detected a newer Amazon Linux AMI and attempted
to plan an EC2 replacement.

The lifecycle prevent_destroy configuration blocked the operation.
The AMI was subsequently pinned to the existing version,
resulting in a clean Terraform plan with no infrastructure changes.

### Application Startup Timing

The initial HTTP health request failed while the application
was starting. The configured retry mechanism successfully
verified application health after startup.

## Verified Results

| Test | Result |
|---|---|
| Docker build | Passed |
| CI application health test | Passed |
| GHCR image publishing | Passed |
| AWS OIDC authentication | Passed |
| AWS SSM deployment execution | Passed |
| EC2 application health endpoint | Passed |
| Terraform validation | Passed |
| Full Terraform plan | No changes |
| EC2 shutdown verification | Passed |

The successful AWS SSM deployment execution took 11.88 seconds.

## Cost Management

The EC2 instance is stopped when not required for testing.
Persistent EBS storage may continue to incur charges.

This is a learning and portfolio project rather than an
always-running production service.

## Future Improvements

- Remote Terraform state management.
- Container vulnerability scanning.
- Centralized logging and monitoring.
- Automated rollback.
- Zero-downtime deployment.
- Multi-environment infrastructure.
- Automated infrastructure security checks.

## Author

Rizwan Vahora

Built as a hands-on DevOps project to demonstrate cloud
infrastructure management, CI/CD automation, containerization,
secure deployment, and practical troubleshooting.
