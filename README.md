# EC2 Instance Module

Terraform module for provisioning EC2 instances with no-code self-service via HCP Terraform.

Published to: `app.terraform.io/Bob_for_terraform/ec2/aws`

## What App Owners Configure

App owners provision EC2 instances through the TFC no-code UI by filling in a simple form:

| Variable | Description | Example |
|----------|-------------|---------|
| `name` | Name for your EC2 instance | `payments-api` |
| `size` | Instance size (small/medium/large) | `medium` |
| `environment` | Deployment environment | `dev`, `staging`, `prod` |
| `team` | Your team name | `payments-platform` |
| `owner` | Your email address | `you@company.com` |

### Instance Sizes

| Size | Instance Type | vCPU | Memory | Use Case |
|------|--------------|------|--------|----------|
| small | t3.micro | 2 | 1 GB | Dev/test, small workloads |
| medium | t3.small | 2 | 2 GB | Standard applications |
| large | t3.medium | 2 | 4 GB | Memory-intensive apps |

## What Platform Team Configures

Platform-managed inputs are set as workspace variables by the platform team. App owners don't configure these:

- `ami_id` — Approved AMI for the instance
- `subnet_id` — Network subnet (controls blast radius)
- `vpc_security_group_ids` — Security groups (enforces network policies)

## Outputs

After provisioning, app owners receive:

- `instance_id` — For support tickets and monitoring
- `private_ip` — For internal service connections
- `public_ip` — For external access (if assigned)
- `instance_type` — Confirmation of what was provisioned
- `availability_zone` — Where the instance is running
- `tags` — All applied tags for cost tracking

## Usage (HCL)

If using this module in Terraform code (not no-code UI):

```hcl
module "my_instance" {
  source  = "app.terraform.io/Bob_for_terraform/ec2/aws"
  version = "~> 1.0"
  
  # App owner inputs
  name        = "my-application"
  size        = "medium"
  environment = "prod"
  team        = "my-team"
  owner       = "me@company.com"
  
  # Platform-managed (set as workspace variables)
  ami_id                 = var.ami_id
  subnet_id              = var.subnet_id
  vpc_security_group_ids = var.vpc_security_group_ids
}
```

## Governance

This module enforces:

- **Required tags** — Environment, Team, Owner, ManagedBy, Module (cannot be overridden)
- **Size constraints** — Only small/medium/large allowed (prevents cost overruns)
- **Email validation** — Owner must be a valid email address
- **Environment validation** — Only dev/staging/prod allowed

## Support

For questions or issues:
- Platform team: Contact your platform engineering team
- Module source: `github.com/divya-kapur/terraform-aws-ec2`