locals {
  # Flatten group -> policies into one map keyed "Group/Policy"
  group_policy_attachments = merge([
    for group, cfg in var.groups : {
      for policy in cfg.policies : "${group}/${policy}" => {
        group  = group
        policy = policy
      }
    }
  ]...)

  # user -> group (each user belongs to exactly one group)
  user_groups = merge([
    for group, cfg in var.groups : {
      for user in cfg.users : user => group
    }
  ]...)
}

# ---------- Groups ----------
resource "aws_iam_group" "this" {
  for_each = var.groups

  name = each.key
  path = "/"
}

# ---------- Managed policies on groups ----------
resource "aws_iam_group_policy_attachment" "this" {
  for_each = local.group_policy_attachments

  group      = aws_iam_group.this[each.value.group].name
  policy_arn = "arn:aws:iam::aws:policy/${each.value.policy}"
}

# ---------- Users ----------
resource "aws_iam_user" "this" {
  for_each = local.user_groups

  name          = each.key
  path          = "/"
  force_destroy = true

  tags = {
    Group = each.value
  }
}

# ---------- Group membership ----------
resource "aws_iam_user_group_membership" "this" {
  for_each = local.user_groups

  user   = aws_iam_user.this[each.key].name
  groups = [aws_iam_group.this[each.value].name]
}
