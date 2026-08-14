###############################################################
# Web ACL ID
###############################################################

output "web_acl_id" {

  description = "ID of the AWS WAFv2 Web ACL."

  value = aws_wafv2_web_acl.this.id

}

###############################################################
# Web ACL ARN
###############################################################

output "web_acl_arn" {

  description = "ARN of the AWS WAFv2 Web ACL."

  value = aws_wafv2_web_acl.this.arn

}

###############################################################
# Web ACL Name
###############################################################

output "web_acl_name" {

  description = "Name of the AWS WAFv2 Web ACL."

  value = aws_wafv2_web_acl.this.name

}

###############################################################
# Log Group
###############################################################

output "log_group_name" {

  description = "CloudWatch Log Group name."

  value = try(
    aws_cloudwatch_log_group.waf[0].name,
    null
  )

}

output "log_group_arn" {

  description = "CloudWatch Log Group ARN."

  value = try(
    aws_cloudwatch_log_group.waf[0].arn,
    null
  )

}

