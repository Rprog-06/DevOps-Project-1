data "aws_caller_identity" "current" {}

data "aws_partition" "current" {}

# GitHub OIDC identity provider
resource "aws_iam_openid_connect_provider" "github" {
  url = "https://token.actions.githubusercontent.com"

  client_id_list = [
    "sts.amazonaws.com"
  ]
}

# GitHub Actions deployment role
resource "aws_iam_role" "github_deploy" {
  name = "${var.project_name}-github-deploy"

  max_session_duration = 3600

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Federated = aws_iam_openid_connect_provider.github.arn
        }

        Action = "sts:AssumeRoleWithWebIdentity"

        Condition = {
          StringEquals = {
            "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com"

            "token.actions.githubusercontent.com:sub" = "repo:Rprog-06@145431249/DevOps-Project-1@1479340421:ref:refs/heads/main"
          }
        }
      }
    ]
  })
}

# Restricted deployment permissions
resource "aws_iam_role_policy" "github_deploy" {
  name = "${var.project_name}-ssm-deploy"
  role = aws_iam_role.github_deploy.id

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid    = "DeployToProjectInstance"
        Effect = "Allow"

        Action = [
          "ssm:SendCommand"
        ]

        Resource = [
          aws_instance.app.arn,
          "arn:${data.aws_partition.current.partition}:ssm:ap-southeast-2::document/AWS-RunShellScript"
        ]
      },
      {
        Sid    = "ReadDeploymentStatus"
        Effect = "Allow"

        Action = [
          "ssm:GetCommandInvocation"
        ]

        Resource = "*"
      }
    ]
  })
}

output "github_deploy_role_arn" {
  description = "IAM role ARN for GitHub Actions deployment"
  value       = aws_iam_role.github_deploy.arn
}
