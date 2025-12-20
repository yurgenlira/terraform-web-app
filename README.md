# Terraform Web App Infrastructure

This repository contains Terraform configurations for deploying a basic web application infrastructure on AWS.

## Architecture

The project is divided into two main environments:

- **bootstrap**: Used to initialize the shared infrastructure required for Terraform backend (S3 bucket for state storage).
- **web-app-module**: A reusable module containing the core application stack (EC2, S3, RDS, Networking).
- **test**: An environment that deploys multiple instances of the `web-app-module` to demonstrate scalability and modularity.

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
2. Prepare your variables:
   - Copy `terraform.tfvars.example` (if available) or create `terraform.tfvars`.
   - Update the values in `terraform.tfvars`.
   - **Note**: For sensitive database passwords (`db_pass_1`, `db_pass_2`), it is recommended to pass them via CLI to avoid storage in plain text:
     ```bash
     terraform plan -out=plan.out -var "db_pass_1=pass1" -var "db_pass_2=pass2"
     ```
3. Initialize Terraform:
   ```bash
   terraform init
   ```
4. Preview the changes and save the plan:
   ```bash
   terraform plan -out=plan.out
   ```
5. Apply the saved plan:
   ```bash
   terraform apply "plan.out"
   ```
6. Observe Outputs:
   Terraform will output the public IPs of the instances and the database address upon successful completion.

## Infrastructure Details

- **EC2 AMI**: Dynamically fetched based on criteria in `web-app-module/variables.tf`.
- **Instance Type**: Configured per module instance (e.g., `t3.micro`).
- **Database**: PostgreSQL 18 on RDS.
- **State Management**: S3 with native locking (`use_lockfile = true`).
- **Modularity**: Fully modularized architecture with a reusable `web-app-module`.

## Repository Structure

- `/bootstrap`: S3 bucket for Terraform state management.
- `/web-app-module`: Reusable module for the web application stack.
- `/test`: Environment for testing multi-instance deployments.
- `.gitignore`: Standard Terraform ignore patterns.
- `CHANGELOG.md`: Project history and versioning.
- `.husky/GIT_CONVENTION.md`: Git hooks and commit message standards.
- `README.md`: This file.

## Development

This project uses [Husky](https://github.com/typicode/husky) and [Commitlint](https://commitlint.js.org/) to enforce **Conventional Commits**. Please refer to [.husky/GIT_CONVENTION.md](./.husky/GIT_CONVENTION.md) for details on formatting your commit messages and working with Git hooks.

## Cleanup

To destroy the infrastructure and avoid costs:

```bash
# In test directory
terraform destroy

# In bootstrap directory (optional, if you want to remove the state bucket)
terraform destroy
```
