# Terraform AWS — configurable Variables

Deploy an Amazon Linux 2023 EC2 web server with Nginx.

## Architecture

- VPC and public subnet
- Internet gateway and public route table
- Security group allowing HTTP from a configured IPv4 address
- EC2 instance with automatic Nginx installation
- Encrypted root disk

## Learning objectives

- Declare typed input variables and defaults
- Supply values through terraform.tfvars
- Reference variables inside resources
- Build resource names using string interpolation

## Requirements

- Terraform, AWS CLI, and Git
- AWS credentials with permissions to deploy the resources
- A public IPv4 address for the HTTP allow rule

## Deploy

Configure the AWS profile used by the provider.
Copy terraform.tfvars.example to terraform.tfvars.
Replace YOUR_PUBLIC_IPV4 with your current public IPv4 address.

```shell
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply
terraform output -raw web_url
```

Open the output URL over HTTP after Nginx finishes installing.

## Verify

Confirm the page displays the server hostname.
Run terraform plan and confirm no changes.

## Cleanup

Run terraform destroy from this project directory.
Review the proposed deletions before approving.

## Costs

EC2, EBS, and public IPv4 usage may incur AWS charges.