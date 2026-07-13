# Terraform-aws-basics

## Project Scenario
As a Junior Cloud Engineer at ABC Cloud Solutions, this project transitions the company's manual AWS infrastructure management to a programmatic, automated workflow using Terraform (Infrastructure as Code).

## Requirements Implemented
* **AWS Provider:** Configured using the official `hashicorp/aws` provider, pinned securely to a compatible `6.x` version, and set to target the `us-east-1` region.
* **Identity Management:** Programmatically provisioned three distinct IAM users:
  * `developer1`
  * `developer2`
  * `developer3`
* **Storage Allocation:** Provisioned a globally unique Amazon S3 bucket with **Bucket Versioning** explicitly enabled.
* **Resource Tagging:** Implemented mandatory tracking tags on infrastructure assets:
  * `Environment = Development`
  * `Owner = Jesse`

## How to Deploy This Infrastructure

### Prerequisites
1. Ensure Terraform (`>= 1.5.0`) is installed in your local environment.
2. Configure your local terminal with valid AWS administrative credentials (`aws configure`).

# Deployment & Lifecycle Instructions

## Prerequisites

1. Install Terraform in your local environment (WSL2/Ubuntu).
2. Configure local terminal credentials using the AWS CLI:

   ```
   aws configure
   ```

   **Note:** The deploying AWS identity must have the `IAMFullAccess` and `AmazonS3FullAccess` permission policies attached to execute structural modifications.

## Deployment Steps

1. **Initialize Working Directory**
   Download required HashiCorp provider plugins and initialize backend state:

   ```
   terraform init
   ```

2. **Validate Syntax**
   Verify configuration syntax and internal consistency:

   ```
   terraform validate
   ```

3. **Review Execution Plan**
   Generate a dry-run execution blueprint showing exactly what resources will be built:

   ```
   terraform plan
   ```

4. **Apply Changes**
   Provision live infrastructure directly into the AWS Cloud account:

   ```
   terraform apply
   ```

## Security & Repository Governance

Per engineering guidelines, this project enforces strict isolation of credentials and state management. The `.gitignore` policy blocks the following from being committed to version control:

- `.terraform/` — local plugin caches
- `terraform.tfstate` / `terraform.tfstate.backup` — state tracking metadata containing private resource IDs
- Private variable deployment files (`*.tfvars`)
