locals {
  site_domain_name = "www.${var.domain_name}"
}

data "cloudflare_zone" "local" {
  zone_id = var.cloudflare_zone_id
}

# Projet Cloudflare Pages
resource "cloudflare_pages_project" "site" {
  account_id        = var.cloudflare_account_id
  name              = var.site_name
  production_branch = "main"

  deployment_configs = {
    production = {
    }

    preview = {
    }
  }
}
