# Terraform Learning Journey

I was learning Terraform during this process.
I basically created AWS resources, in my case an EC2 instance, using Terraform.

## What I Built
- Deployed an EC2 instance on AWS using Terraform modules
- Configured remote state management using S3 and DynamoDB
- Fixed bugs in existing Terraform code

## Tech Stack
- Terraform
- AWS
- S3
- DynamoDB
- EC2

## Project Structure
```
terraform-learning-journey/
├── README.md
├── main.tf
└── modules/
    └── ec2_instance/
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

## How It Works

Instead of using static AWS credentials, I attached an IAM role to the EC2
instance I had created earlier. Terraform picks up permissions through the
EC2 metadata service automatically.

## Modules

The EC2 instance is not created directly in main.tf.
Instead it is abstracted into a reusable module under
modules/ec2_instance/. This means the same module can
be reused across multiple environments like dev,
staging and production by just changing the input
variables.

## Remote Backend

The Terraform state file is stored in a central server, which is the S3
storage service, instead of locally. DynamoDB is used for state locking
to prevent two people running Terraform at the same time from corrupting it.

## Key Concepts Learned
- **Terraform Lifecycle** — init, plan, apply, destroy
- **State Files** — what they are, why they are dangerous locally
- **Remote Backends** — S3 + DynamoDB setup
- **Modules** — reusable infrastructure components
- **IAM Roles** — secure authentication without static credentials
- **Region-specific AMIs** — AMI IDs differ across AWS regions

## Commands Used
```bash
# Initialize Terraform with remote backend
terraform init -reconfigure

# Preview changes before applying
terraform plan

# Apply the changes
terraform apply

# Destroy infrastructure when done
terraform destroy
```

## Outcome
Successfully deployed an EC2 instance in eu-north-1 using Terraform modules
with remote state management. Infrastructure was created, verified in the
AWS console, and destroyed cleanly.
