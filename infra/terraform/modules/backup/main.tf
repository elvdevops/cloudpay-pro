###############################################################
# Backup Vault
###############################################################

resource "aws_backup_vault" "this" {

  name = "${var.project_name}-${var.environment}-backup-vault"

  kms_key_arn = var.kms_key_arn

  tags = merge(
    var.tags,
    {
      Name = "${var.project_name}-${var.environment}-backup-vault"
    }
  )
}

###############################################################
# Backup Plan
###############################################################

resource "aws_backup_plan" "this" {

  name = "${var.project_name}-${var.environment}-backup-plan"

  #############################################################
  # Daily Backup Rule
  #############################################################

  rule {

    rule_name = "daily-backup"

    target_vault_name = aws_backup_vault.this.name

    schedule = var.daily_backup_schedule

    lifecycle {

      delete_after = var.daily_retention_days

    }

  }

  #############################################################
  # Weekly Backup Rule
  #############################################################

  rule {

    rule_name = "weekly-backup"

    target_vault_name = aws_backup_vault.this.name

    schedule = var.weekly_backup_schedule

    lifecycle {

      cold_storage_after = var.weekly_cold_storage_days

      delete_after = var.weekly_retention_days

    }

  }

  #############################################################
  # Monthly Backup Rule
  #############################################################

  rule {

    rule_name = "monthly-backup"

    target_vault_name = aws_backup_vault.this.name

    schedule = var.monthly_backup_schedule

    lifecycle {

      cold_storage_after = var.monthly_cold_storage_days

      delete_after = var.monthly_retention_days

    }

  }

  tags = var.tags

}

###############################################################
# Backup Selection
###############################################################

resource "aws_backup_selection" "this" {

  iam_role_arn = var.backup_role_arn

  name = "${var.project_name}-${var.environment}-selection"

  plan_id = aws_backup_plan.this.id

  resources = var.resource_arns

}
