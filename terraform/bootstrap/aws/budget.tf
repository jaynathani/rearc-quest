resource "aws_budgets_budget" "monthly" {
  name         = "rearc-quest-monthly"
  budget_type  = "COST"
  time_unit    = "MONTHLY"
  limit_unit   = "USD"
  limit_amount = "50"


  #Counting usage, so credits don't make it look $0
  cost_types {
    include_credit = false
    include_refund = false
  }

  dynamic "notification" {
    for_each = toset([for t in var.budget_thresholds_usd : tostring(t)])
    content {
      comparison_operator        = "GREATER_THAN"
      notification_type          = "ACTUAL"
      threshold                  = tonumber(notification.value)
      threshold_type             = "ABSOLUTE_VALUE"
      subscriber_email_addresses = [var.budget_alert_email]
    }
  }

}