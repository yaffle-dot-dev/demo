# Regression fixture for yaffle-dot-dev/yaffle#289 (routed to the pr-289 preview): Yaffle must read providers from
# parsed Terraform blocks. Nothing below declares a provider.
locals {
  # Same shape as lamalex/russet infra/load-controller/trust.tf: "Resource" ends in "source".
  broker_rules = {
    qualified-reader = [{ Effect = "Allow", Action = "s3:GetObject", Resource = "arn:aws:s3:::example-bucket/russet-load/qualified/v1/*.qualification.json" }]
  }

  provider_text_in_heredoc = <<-EOT
    provider "heredoc" {}
  EOT
}

output "provider_extraction_proof" {
  value = jsonencode({ rules = local.broker_rules, text = local.provider_text_in_heredoc })
}
