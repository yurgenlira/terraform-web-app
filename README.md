# Terraform Web App Infrastructure

This repository contains Terraform configurations for deploying a basic web application infrastructure on AWS.

## Architecture

The project is divided into two main environments:

- **bootstrap**: Used to initialize the shared infrastructure required for Terraform backend (S3 bucket for state storage).
- **test**: Contains the main application resources, including:
  - **EC2 Instances**: Web servers running Ubuntu 24.04 LTS.
  - **S3 Bucket**: For application data storage.
  - **RDS Instance**: A PostgreSQL database.
  - **Networking**: Configured using the default VPC and security groups.

## Prerequisites

- [Terraform](https://www.terraform.io/downloads.html) (>= 1.5.0)
- [AWS CLI](https://aws.amazon.com/cli/) configured with appropriate credentials.
- AWS Account access.

## Getting Started

### 1. Initialize Backend (Bootstrap)

Before deploying the main application, you need to create the S3 bucket that will store the Terraform state.

1. Navigate to the `bootstrap` directory:
   ```bash
   cd bootstrap
   ```
2. Initialize and deploy. **Note**: If it's the first time, ensure the `backend "s3"` block in `main.tf` is commented out until the bucket exists.
   ```bash
   terraform init
   terraform apply
   ```
3. Once the bucket is created, uncomment the backend block and run `terraform init` again to migrate the local state to the S3 bucket.

### 2. Deploy the Application (Test)

1. Navigate to the `test` directory:
   ```bash
   cd ../test
   ```
2. Initialize Terraform:
   ```bash
   terraform init
   ```
3. Preview the changes:
   ```bash
   terraform plan
   ```
4. Apply the configuration:
   ```bash
   terraform apply
   ```

## Infrastructure Details

- **EC2 AMI**: Dynamically fetched latest Ubuntu 24.04 LTS in `us-east-1`.
- **Instance Type**: `t3.micro`.
- **Database**: PostgreSQL 16 on RDS (`db.t3.micro`).
- **State Management**: S3 with native locking (`use_lockfile = true`).

## Repository Structure

- `/bootstrap`: S3 bucket for Terraform state management.
- `/test`: Main application infrastructure (EC2, RDS, S3).
- `.gitignore`: Standard Terraform ignore patterns.
- `CHANGELOG.md`: Project history and versioning.
- `README.md`: This file.

## Cleanup

To destroy the infrastructure and avoid costs:

```bash
# In test directory
terraform destroy

# In bootstrap directory (optional, if you want to remove the state bucket)
terraform destroy
```
