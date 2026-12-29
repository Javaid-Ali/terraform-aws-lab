# AWS infrastructure with Terraform

Creates three AWS resources, plus the security settings they need:

| Resource | Configuration |
|---|---|
| EC2 instance | Amazon Linux 2023, `t3.micro`, runs an nginx page |
| RDS instance | MySQL 8.4, `db.t3.micro`, 20 GB, private |
| S3 bucket | Versioned, public access blocked |

MySQL accepts connections only from the EC2 instance's security group.

## Prerequisites

- Terraform 1.5 or later
- AWS CLI, configured with `aws configure`
- An AWS account with a default VPC in the chosen region (default `ap-southeast-2`)

## Usage

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

Type `yes` to confirm. RDS is the slowest resource and usually takes several minutes.

## Verify

```bash
terraform state list
terraform output
```

Open the `ec2_url` output in a browser. The page can take a minute or two to appear after apply finishes.

## Clean up

These resources can cost money while they exist. Remove them when finished:

```bash
terraform destroy
```

## Security

The generated database password is stored in `terraform.tfstate`, which `.gitignore` excludes. Do not commit state files or AWS keys.
