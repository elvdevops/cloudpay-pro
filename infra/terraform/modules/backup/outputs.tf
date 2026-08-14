###############################################################
# Backup Vault
###############################################################

output "backup_vault_name" {

  description = "Backup Vault Name"

  value = aws_backup_vault.this.name

}

output "backup_vault_arn" {

  description = "Backup Vault ARN"

  value = aws_backup_vault.this.arn

}

###############################################################
# Backup Plan
###############################################################

output "backup_plan_id" {

  description = "Backup Plan ID"

  value = aws_backup_plan.this.id

}

output "backup_plan_arn" {

  description = "Backup Plan ARN"

  value = aws_backup_plan.this.arn

}

###############################################################
# Backup Selection
###############################################################

output "backup_selection_id" {

  description = "Backup Selection ID"

  value = aws_backup_selection.this.id

}
