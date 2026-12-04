variable "aws_region" {
  description = "AWS region for the provider (IAM is global, but the provider still needs a region)."
  type        = string
  default     = "eu-central-1"
}

variable "tags" {
  description = "Tags applied to all taggable resources."
  type        = map(string)
  default = {
    Project   = "AWS_project_IAM"
    ManagedBy = "Terraform"
  }
}

variable "groups" {
  description = "IAM groups: the AWS managed policies attached to each group and the users that belong to it."
  type = map(object({
    policies = list(string)
    users    = list(string)
  }))

  default = {
    Developers = {
      policies = [
        "AmazonEC2FullAccess",
        "AmazonS3FullAccess",
        "CloudWatchLogsReadOnlyAccess",
      ]
      users = ["Developer1", "Developer2", "Developer3", "Developer4"]
    }

    Operations = {
      policies = [
        "AmazonEC2FullAccess",
        "AmazonRDSFullAccess",
        "AmazonSSMFullAccess",
        "CloudWatchFullAccess",
      ]
      users = ["Operator1", "Operator2"]
    }

    Finance = {
      policies = [
        "AWSBillingReadOnlyAccess",
        "AWSBudgetsReadOnlyAccess",
      ]
      users = ["FinanceManager"]
    }

    Analysts = {
      policies = [
        "AmazonRDSReadOnlyAccess",
        "AmazonS3ReadOnlyAccess",
      ]
      users = ["Analyst1", "Analyst2", "Analyst3"]
    }
  }
}
