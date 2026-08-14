###############################################################
# Repository URLs
###############################################################

output "repository_urls" {

  description = "Repository URLs"

  value = {

    for repo, repository in aws_ecr_repository.repositories :

    repo => repository.repository_url

  }

}

###############################################################
# Repository ARNs
###############################################################

output "repository_arns" {

  description = "Repository ARNs"

  value = {

    for repo, repository in aws_ecr_repository.repositories :

    repo => repository.arn

  }

}

###############################################################
# Repository Names
###############################################################

output "repositories" {

  description = "Repository names"

  value = keys(aws_ecr_repository.repositories)

}
