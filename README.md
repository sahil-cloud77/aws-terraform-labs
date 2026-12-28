# Terraform AWS Infrastructure (Lab / Portfolio)

> *Note:* This repository was built for *learning, testing, and interview portfolio* purposes. terraform.tfvars is intentionally not tracked so that sensitive or environment-specific values are not committed to the repository.

## Project Structure

```text
Terraform1/
├── bootstrap/
│   ├── main.tf
│   ├── provider.tf
│   └── outputs.tf
├── modules/
│   ├── VPC/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── EC2/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── S3/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── environments/
│   └── dev/
│       ├── backend.tf
│       ├── provider.tf
│       ├── main.tf
│       ├── variables.tf
│       ├── locals.tf
│       ├── outputs.tf
│       └── terraform.tfvars.example
└── .gitignore