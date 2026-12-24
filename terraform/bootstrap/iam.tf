resource "aws_iam_role" "github_plan" {
  name = "ha-github-plan-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = var.enable_github_oidc ? "Allow" : "Deny"
        Principal = {
          Federated = aws_iam_openid_connect_provider.github.arn
        }
        Action = "sts:AssumeRoleWithWebIdentity"
        Condition = {
          StringEquals = {
            "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com"
            "token.actions.githubusercontent.com:sub" = "repo:${var.github_oidc_repository}:ref:refs/heads/main"
          }
        }
      }
    ]
  })

  tags = {
    Project   = var.project_name
    ManagedBy = "Terraform"
  }
}

resource "aws_iam_role_policy" "github_plan" {
  name = "ha-github-plan-policy"
  role = aws_iam_role.github_plan.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "ReadInfrastructure"
        Effect = "Allow"
        Action = [
          "ec2:Describe*",
          "elasticloadbalancing:Describe*",
          "ec2:GetManagedPrefixListEntries",
          "autoscaling:Describe*",
          "iam:Get*",
          "iam:List*",
          "cloudfront:Get*",
          "cloudfront:List*",
          "wafv2:Get*",
          "wafv2:List*",
          "cloudwatch:Describe*",
          "cloudwatch:Get*",
          "cloudwatch:List*",
          "logs:Describe*",
          "logs:List*",
          "sns:GetTopicAttributes",
          "sns:List*",
          "cloudtrail:Describe*",
          "cloudtrail:Get*",
          "cloudtrail:List*"
        ]
        Resource = "*"
      },
      {
        Sid      = "ListStateBucket"
        Effect   = "Allow"
        Action   = "s3:ListBucket"
        Resource = aws_s3_bucket.state.arn
      },
      {
        Sid    = "ReadTerraformState"
        Effect = "Allow"
        Action = "s3:GetObject"
        Resource = [
          "${aws_s3_bucket.state.arn}/dev/terraform.tfstate",
          "${aws_s3_bucket.state.arn}/prod/terraform.tfstate"
        ]
      },
      {
        Sid    = "ManageStateLock"
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject"
        ]
        Resource = [
          "${aws_s3_bucket.state.arn}/dev/terraform.tfstate.tflock",
          "${aws_s3_bucket.state.arn}/prod/terraform.tfstate.tflock"
        ]
      },
      {
        Sid    = "ReadAuditBucket"
        Effect = "Allow"
        Action = [
          "s3:Get*",
          "s3:ListBucket"
        ]
        Resource = "arn:aws:s3:::${var.project_name}-prod-audit-${data.aws_caller_identity.current.account_id}"
      }
    ]
  })
}

resource "aws_iam_role" "github_apply" {
  name = "ha-github-apply-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = var.enable_github_oidc ? "Allow" : "Deny"
        Principal = {
          Federated = aws_iam_openid_connect_provider.github.arn
        }
        Action = "sts:AssumeRoleWithWebIdentity"
        Condition = {
          StringEquals = {
            "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com"
            "token.actions.githubusercontent.com:sub" = "repo:${var.github_oidc_repository}:ref:refs/heads/main"
          }
        }
      }
    ]
  })

  tags = {
    Project   = var.project_name
    ManagedBy = "Terraform"
  }
}

resource "aws_iam_role_policy" "github_apply" {
  name = "ha-github-apply-policy"
  role = aws_iam_role.github_apply.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid      = "ListStateBucket"
        Effect   = "Allow"
        Action   = "s3:ListBucket"
        Resource = aws_s3_bucket.state.arn
      },
      {
        Sid    = "ManageTerraformState"
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject"
        ]
        Resource = [
          "${aws_s3_bucket.state.arn}/dev/terraform.tfstate",
          "${aws_s3_bucket.state.arn}/prod/terraform.tfstate"
        ]
      },
      {
        Sid    = "ManageStateLock"
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject"
        ]
        Resource = [
          "${aws_s3_bucket.state.arn}/dev/terraform.tfstate.tflock",
          "${aws_s3_bucket.state.arn}/prod/terraform.tfstate.tflock"
        ]
      },
      {
        Sid      = "ReadNetwork"
        Effect   = "Allow"
        Action   = ["ec2:Describe*", "ec2:GetManagedPrefixListEntries"]
        Resource = "*"
      },
      {
        Sid    = "ManageNetwork"
        Effect = "Allow"
        Action = [
          "ec2:CreateVpc",
          "ec2:DeleteVpc",
          "ec2:ModifyVpcAttribute",
          "ec2:CreateSubnet",
          "ec2:DeleteSubnet",
          "ec2:ModifySubnetAttribute",
          "ec2:CreateInternetGateway",
          "ec2:DeleteInternetGateway",
          "ec2:AttachInternetGateway",
          "ec2:DetachInternetGateway",
          "ec2:CreateNatGateway",
          "ec2:DeleteNatGateway",
          "ec2:AllocateAddress",
          "ec2:ReleaseAddress",
          "ec2:CreateRouteTable",
          "ec2:DeleteRouteTable",
          "ec2:AssociateRouteTable",
          "ec2:DisassociateRouteTable",
          "ec2:ReplaceRouteTableAssociation",
          "ec2:CreateRoute",
          "ec2:DeleteRoute",
          "ec2:ReplaceRoute",
          "ec2:CreateTags",
          "ec2:DeleteTags"
        ]
        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_role_policy" "github_apply_workload" {
  name = "ha-github-apply-workload-policy"
  role = aws_iam_role.github_apply.id

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid    = "ManageApplicationInfrastructure"
        Effect = "Allow"
        Action = [
          "ec2:CreateSecurityGroup",
          "ec2:DeleteSecurityGroup",
          "ec2:AuthorizeSecurityGroup*",
          "ec2:RevokeSecurityGroup*",
          "ec2:ModifySecurityGroupRules",
          "ec2:CreateLaunchTemplate*",
          "ec2:DeleteLaunchTemplate*",
          "ec2:ModifyLaunchTemplate",
          "ec2:RunInstances",
          "elasticloadbalancing:*",
          "autoscaling:*",
          "cloudfront:*",
          "wafv2:*",
          "cloudwatch:*",
          "logs:*",
          "cloudtrail:*"
        ]
        Resource = "*"
      },
      {
        Sid    = "ManageApplicationInstanceProfile"
        Effect = "Allow"
        Action = [
          "iam:CreateInstanceProfile",
          "iam:DeleteInstanceProfile",
          "iam:GetInstanceProfile",
          "iam:AddRoleToInstanceProfile",
          "iam:RemoveRoleFromInstanceProfile",
          "iam:TagInstanceProfile",
          "iam:UntagInstanceProfile"
        ]
        Resource = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:instance-profile/${var.project_name}-prod-app-profile"
      },
      {
        Sid    = "ReadApplicationRole"
        Effect = "Allow"
        Action = [
          "iam:GetRole",
          "iam:ListInstanceProfilesForRole"
        ]
        Resource = aws_iam_role.app["prod"].arn
      },
      {
        Sid      = "PassApplicationRole"
        Effect   = "Allow"
        Action   = "iam:PassRole"
        Resource = aws_iam_role.app["prod"].arn

        Condition = {
          StringEquals = {
            "iam:PassedToService" = "ec2.amazonaws.com"
          }
        }
      },
      {
        Sid      = "CreateServiceLinkedRoles"
        Effect   = "Allow"
        Action   = "iam:CreateServiceLinkedRole"
        Resource = "*"

        Condition = {
          StringEquals = {
            "iam:AWSServiceName" = [
              "autoscaling.amazonaws.com",
              "elasticloadbalancing.amazonaws.com"
            ]
          }
        }
      },
      {
        Sid    = "ManageAuditBucket"
        Effect = "Allow"
        Action = [
          "s3:Get*",
          "s3:ListBucket*",
          "s3:CreateBucket",
          "s3:DeleteBucket*",
          "s3:PutBucket*",
          "s3:PutEncryptionConfiguration",
          "s3:DeleteObject*"
        ]
        Resource = [
          "arn:aws:s3:::${var.project_name}-prod-audit-${data.aws_caller_identity.current.account_id}",
          "arn:aws:s3:::${var.project_name}-prod-audit-${data.aws_caller_identity.current.account_id}/*"
        ]
      }
    ]
  })
}

resource "aws_iam_role" "github_packer" {
  name = "ha-github-packer-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = var.enable_github_oidc ? "Allow" : "Deny"
        Principal = {
          Federated = aws_iam_openid_connect_provider.github.arn
        }
        Action = "sts:AssumeRoleWithWebIdentity"
        Condition = {
          StringEquals = {
            "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com"
            "token.actions.githubusercontent.com:sub" = "repo:${var.github_oidc_repository}:environment:packer"
          }
        }
      }
    ]
  })

  tags = {
    Project   = var.project_name
    ManagedBy = "Terraform"
  }
}

resource "aws_iam_role_policy" "github_packer" {
  name = "ha-github-packer-policy"
  role = aws_iam_role.github_packer.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid      = "ReadEC2Resources"
        Effect   = "Allow"
        Action   = ["ec2:Describe*"]
        Resource = "*"
      },
      {
        Sid    = "ManageBuildInstances"
        Effect = "Allow"
        Action = [
          "ec2:RunInstances",
          "ec2:StopInstances",
          "ec2:TerminateInstances",
          "ec2:ModifyInstanceAttribute",
          "ec2:CreateTags"
        ]
        Resource = "*"
      },
      {
        Sid    = "ManageTemporaryAccess"
        Effect = "Allow"
        Action = [
          "ec2:CreateKeyPair",
          "ec2:DeleteKeyPair",
          "ec2:CreateSecurityGroup",
          "ec2:DeleteSecurityGroup",
          "ec2:AuthorizeSecurityGroupIngress",
          "ec2:RevokeSecurityGroupIngress"
        ]
        Resource = "*"
      },
      {
        Sid    = "ManageImagesAndSnapshots"
        Effect = "Allow"
        Action = [
          "ec2:CreateImage",
          "ec2:CopyImage",
          "ec2:RegisterImage",
          "ec2:DeregisterImage",
          "ec2:ModifyImageAttribute",
          "ec2:CreateSnapshot",
          "ec2:DeleteSnapshot",
          "ec2:ModifySnapshotAttribute"
        ]
        Resource = "*"
      },
      {
        Sid    = "ManageBuildVolumes"
        Effect = "Allow"
        Action = [
          "ec2:CreateVolume",
          "ec2:DeleteVolume",
          "ec2:AttachVolume",
          "ec2:DetachVolume"
        ]
        Resource = "*"
      }
    ]
  })
}