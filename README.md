# AWS IAM – Groups & Users with Terraform

Terraform project that creates IAM groups, attaches AWS managed policies to them and creates IAM users assigned to those groups.

## What gets created

| Group | Users | AWS managed policies |
|---|---|---|
| **Developers** | Developer1, Developer2, Developer3, Developer4 | AmazonEC2FullAccess, AmazonS3FullAccess, CloudWatchLogsReadOnlyAccess |
| **Operations** | Operator1, Operator2 | AmazonEC2FullAccess, AmazonRDSFullAccess, AmazonSSMFullAccess, CloudWatchFullAccess |
| **Finance** | FinanceManager | AWSBillingReadOnlyAccess, AWSBudgetsReadOnlyAccess |
| **Analysts** | Analyst1, Analyst2, Analyst3 | AmazonRDSReadOnlyAccess, AmazonS3ReadOnlyAccess |

Permissions are granted **only via groups** (no policies attached directly to users), following AWS IAM best practices.

## Structure

```
.
├── versions.tf    # Terraform + AWS provider
├── state.tf       # Remote state backend (S3 with native locking)
├── variables.tf   # Groups, their policies and users (single source of truth)
├── main.tf        # Groups, policy attachments, users, memberships
└── outputs.tf     # ARNs and group membership
```

To add a user or a group, just edit the `groups` variable in `variables.tf`.

## Usage

Prerequisites: Terraform >= 1.10, AWS credentials with IAM permissions (`aws configure`) and an existing S3 bucket for the state.

Create the state bucket once and set its name in `state.tf`:

```bash
aws s3api create-bucket --bucket <your-bucket> --region eu-central-1 \
  --create-bucket-configuration LocationConstraint=eu-central-1
aws s3api put-bucket-versioning --bucket <your-bucket> --versioning-configuration Status=Enabled
aws s3api put-public-access-block --bucket <your-bucket> \
  --public-access-block-configuration BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true
```

```bash
terraform init
terraform plan
terraform apply
```

Clean up:

```bash
terraform destroy
```

## Notes

- Users are created **without** console passwords or access keys. Create credentials separately (e.g. `aws_iam_user_login_profile`, or via IAM Identity Center in real environments).
- Finance users can only see Billing data if *IAM user access to Billing information* is enabled in the account settings (root user).
