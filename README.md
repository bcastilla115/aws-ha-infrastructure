# AWS High Availability Infrastructure

A hands-on Cloud and DevOps portfolio project implementing a highly available web application on AWS using Infrastructure as Code, automated image provisioning, and CI/CD.

## Architecture

```mermaid
flowchart TD
    U[Internet Users] -->|HTTPS| CF[Amazon CloudFront]
    WAF[AWS WAF] --- CF

    subgraph AWS["AWS - us-east-2"]
        subgraph VPC["VPC - 10.10.0.0/16"]
            ALB[Application Load Balancer]

            subgraph AZ1["Availability Zone A"]
                NAT1[NAT Gateway]
                EC1[EC2 - Nginx]
            end

            subgraph AZ2["Availability Zone B"]
                NAT2[NAT Gateway]
                EC2[EC2 - Nginx]
            end

            ALB --> EC1
            ALB --> EC2
            ASG[Auto Scaling Group] --- EC1
            ASG --- EC2
            EC1 --> NAT1
            EC2 --> NAT2
        end

        CW[Amazon CloudWatch]
        CT[AWS CloudTrail]
        S3[S3 Audit Bucket]
        CT --> S3
        EC1 -->|Logs| CW
        EC2 -->|Logs| CW
        ALB -->|Metrics| CW
    end

    CF -->|HTTP - Verified Origin| ALB
```

The application runs on private EC2 instances across two Availability Zones. CloudFront provides public HTTPS access, AWS WAF protects the application, and an Application Load Balancer distributes incoming requests.

## Technologies

| Technology | Purpose |
|---|---|
| AWS | Cloud infrastructure |
| Terraform | Infrastructure as Code |
| Packer | Golden AMI creation |
| Ansible | Server configuration |
| Nginx | Web server |
| GitHub Actions | CI/CD |
| OIDC | Temporary AWS authentication |
| CloudWatch | Monitoring and logging |
| CloudTrail | Infrastructure auditing |

## Infrastructure

- VPC with public and private subnets across two Availability Zones.
- One NAT Gateway per Availability Zone.
- Application Load Balancer.
- Auto Scaling Group with a minimum of two and a maximum of four instances.
- EC2 instances without public IP addresses.
- Golden AMI provisioned with Packer and Ansible.
- CloudFront distribution with AWS WAF.
- CloudWatch alarms and Nginx logs.
- CloudTrail auditing in the deployment region.
- Encrypted and versioned S3 Terraform remote state with state locking.

## CI/CD

GitHub Actions implements four workflows:

| Workflow | Purpose |
|---|---|
| Terraform CI | Terraform configuration validation |
| Image CI | Packer and Ansible validation |
| Security CI | Sensitive file checks |
| Terraform CD | Manual Terraform plan, apply and smoke test |

Terraform CD authenticates to AWS using OIDC instead of permanent AWS access keys.

## Repository Structure

```text
aws-ha-infrastructure/
├── .github/workflows/
├── ansible/
├── packer/
├── terraform/
│   ├── bootstrap/
│   ├── environments/
│   └── modules/
└── docs/
    └── evidence/
```

## Deployment Process

1. Configure AWS authentication.
2. Deploy the Terraform bootstrap resources.
3. Initialize the production remote backend.
4. Deploy the VPC and networking resources.
5. Build the Golden AMI using Packer and Ansible.
6. Configure the generated AMI ID and deploy the remaining infrastructure.
7. Validate the application and CI/CD workflows.

Environment-specific values and secrets are excluded from version control.

## Validation

| Test | Result |
|---|---|
| Application HTTP response | Passed |
| Health endpoint | Passed |
| Application version | Passed |
| Multi-AZ deployment | Passed |
| ALB target health | Passed |
| Traffic distribution between instances | Passed |
| Terraform configuration consistency | Passed |
| GitHub Actions CI validation | Passed |
| OIDC authentication | Passed |
| Terraform CD plan, apply and smoke test | Passed |

## Evidence

### Web Application

![Web Application](docs/evidence/01-web-application.png)

### EC2 Multi-AZ Deployment

![EC2 Multi-AZ](docs/evidence/02-ec2-multi-az.png)

### Target Group Health

![Target Group](docs/evidence/03-target-group-healthy.png)

### Auto Scaling Group

![Auto Scaling Group](docs/evidence/04-auto-scaling-group.png)

### CloudFront and WAF

![CloudFront and WAF](docs/evidence/05-cloudfront-waf.png)

### Monitoring

![CloudWatch](docs/evidence/06-cloudwatch-alarms.png)

### Endpoint Validation

![Endpoint Validation](docs/evidence/07-endpoint-validation.png)

### Load Balancing

![Load Balancing](docs/evidence/08-load-balancing.png)

### Terraform Consistency

![Terraform Plan](docs/evidence/09-terraform-no-changes.png)

### CI/CD

![Terraform CD](docs/evidence/10-terraform-cd-success.png)

## Cost Management

This project is a laboratory deployment for learning and portfolio purposes. Resources should be removed when testing is complete to avoid unnecessary AWS charges.

## Author

Bryan Toledo Castilla