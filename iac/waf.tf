# Custom WAF rules. Adopts the ruleset that already exists on the zone (one per phase).

import {
  to = cloudflare_ruleset.custom_firewall
  id = "zones/${var.cloudflare_zone_id}/428da0b8b228493eaaf87eb2a0225978"
}

resource "cloudflare_ruleset" "custom_firewall" {
  zone_id = var.cloudflare_zone_id
  name    = "default"
  kind    = "zone"
  phase   = "http_request_firewall_custom"

  rules = [
    {
      description = "Check autorised robots and SEO files"
      action      = "skip"
      expression  = "(cf.client.bot) or (http.user_agent contains \"Google-Lens\") or (http.request.uri.path in {\"/robots.txt\" \"/llms.txt\" \"/sitemap-index.xml\" \"/.well-known/ai-catalog.json\" \"/.well-known/ard.json\"}) or (starts_with(http.request.uri.path, \"/sitemap-\") and ends_with(http.request.uri.path, \".xml\"))"
      enabled     = true
      action_parameters = {
        ruleset = "current"
      }
    },
    {
      description = "Canada Only"
      action      = "block"
      expression  = "(ip.src.country ne \"CA\")"
      enabled     = true
    }
  ]
}
