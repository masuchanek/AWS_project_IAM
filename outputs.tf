output "group_arns" {
  description = "ARNs of the created IAM groups."
  value       = { for name, g in aws_iam_group.this : name => g.arn }
}

output "user_arns" {
  description = "ARNs of the created IAM users."
  value       = { for name, u in aws_iam_user.this : name => u.arn }
}

output "users_by_group" {
  description = "Users assigned to each group."
  value       = { for group, cfg in var.groups : group => cfg.users }
}
