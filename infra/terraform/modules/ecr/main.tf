###############################################################
# ECR Repositories
###############################################################

resource "aws_ecr_repository" "repositories" {

  for_each = toset(var.repositories)

  name = each.value

  image_tag_mutability = var.image_tag_mutability

  image_scanning_configuration {
    scan_on_push = var.scan_on_push
  }

  encryption_configuration {
    encryption_type = var.encryption_type

    kms_key = var.kms_key_arn != "" ? var.kms_key_arn : null
  }

  tags = merge(
    var.tags,
    {
      Name = each.value
    }
  )
}

###############################################################
# Lifecycle Policy
###############################################################

resource "aws_ecr_lifecycle_policy" "repositories" {

  for_each = aws_ecr_repository.repositories

  repository = each.value.name

  policy = jsonencode({

    rules = [

      {

        rulePriority = 1

        description = "Keep last ${var.images_to_keep} images"

        selection = {

          tagStatus = "any"

          countType = "imageCountMoreThan"

          countNumber = var.images_to_keep

        }

        action = {

          type = "expire"

        }

      }

    ]

  })

}

###############################################################
# Repository Policy (Optional)
###############################################################

resource "aws_ecr_repository_policy" "repositories" {

  for_each = var.enable_cross_account_pull ? aws_ecr_repository.repositories : {}

  repository = each.value.name

  policy = jsonencode({

    Version = "2012-10-17"

    Statement = [

      {

        Sid = "CrossAccountPull"

        Effect = "Allow"

        Principal = {

          AWS = var.cross_account_principals

        }

        Action = [

          "ecr:BatchCheckLayerAvailability",
          "ecr:BatchGetImage",
          "ecr:GetDownloadUrlForLayer"

        ]

      }

    ]

  })

}
