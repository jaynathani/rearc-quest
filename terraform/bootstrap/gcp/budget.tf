data "google_project" "current" {}

resource "google_billing_budget" "monthly" {
  billing_account = var.billing_account_id
  display_name    = "quest-monthly"

  budget_filter {
    projects = ["projects/${data.google_project.current.number}"]
    # Count usage before credits, else spend will be 0
    credit_types_treatment = "EXCLUDE_ALL_CREDITS"
  }

  amount {
    specified_amount {
      currency_code = "USD"
      units         = "50"
    }
  }

  threshold_rules { threshold_percent = 0.2 }
  threshold_rules { threshold_percent = 0.5 }
  threshold_rules { threshold_percent = 1.0 }

  depends_on = [google_project_service.enabled]
}
