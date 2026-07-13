# terraform-aws-basics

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

### Deployment Steps

1. **Initialize the Workspace**
   Download the specified HashiCorp AWS provider binaries:
   ```bash
   terraform init