# Cloudflare Email Routing records currently configured on the zone.
# Resend's send/track/DKIM records are managed by cloudflare_dns_record.resend
# in main.tf and are intentionally not duplicated here.
# In particular, Resend's send.tipme.ca SPF record is provider-generated
# and remains at ~all; do not add a second record at that name.
# Cloudflare's Email Routing DKIM record is read-only and is intentionally
# observed in Cloudflare rather than managed as a Terraform resource.

import {
  to = cloudflare_dns_record.email_routing_mx_10
  id = "${var.cloudflare_zone_id}/0b0e0873362390be67e37ade9c18ba99"
}

import {
  to = cloudflare_dns_record.email_routing_mx_35
  id = "${var.cloudflare_zone_id}/e44e48da3dadc75941dc764dfd299a17"
}

import {
  to = cloudflare_dns_record.email_routing_mx_43
  id = "${var.cloudflare_zone_id}/8d74fc7dc5ef78fc279e2885eec69a33"
}

import {
  to = cloudflare_dns_record.email_routing_spf
  id = "${var.cloudflare_zone_id}/df146fca5679c45ce83687c065f8707c"
}

import {
  to = cloudflare_dns_record.dmarc
  id = "${var.cloudflare_zone_id}/3febbb14a69de9c517848be85820eeb4"
}

resource "cloudflare_dns_record" "email_routing_mx_10" {
  zone_id  = var.cloudflare_zone_id
  name     = var.domain_name
  type     = "MX"
  content  = "route2.mx.cloudflare.net"
  priority = 10
  ttl      = 1
  proxied  = false
}

resource "cloudflare_dns_record" "email_routing_mx_35" {
  zone_id  = var.cloudflare_zone_id
  name     = var.domain_name
  type     = "MX"
  content  = "route1.mx.cloudflare.net"
  priority = 35
  ttl      = 1
  proxied  = false
}

resource "cloudflare_dns_record" "email_routing_mx_43" {
  zone_id  = var.cloudflare_zone_id
  name     = var.domain_name
  type     = "MX"
  content  = "route3.mx.cloudflare.net"
  priority = 43
  ttl      = 1
  proxied  = false
}

# Current policy is soft-fail. Do not change to -all until every legitimate
# sender has been confirmed; this includes Cloudflare Email Routing and Resend.
# Recommended after validation:
# content = "\"v=spf1 include:_spf.mx.cloudflare.net -all\""
resource "cloudflare_dns_record" "email_routing_spf" {
  zone_id = var.cloudflare_zone_id
  name    = var.domain_name
  type    = "TXT"
  content = "\"v=spf1 include:_spf.mx.cloudflare.net ~all\""
  ttl     = 1
  proxied = false
}

# Current policy remains p=none (monitoring). After reviewing DMARC reports,
# consider moving to p=quarantine and then p=reject.
# Recommended first step after validation:
# content = "\"v=DMARC1; p=quarantine; rua=mailto:5832bb25ee5b43858bbdc5b6478a797c@dmarc-reports.cloudflare.net\""
# Once quarantine has no impact on legitimate email, change p=quarantine to p=reject.
resource "cloudflare_dns_record" "dmarc" {
  zone_id = var.cloudflare_zone_id
  name    = "_dmarc"
  type    = "TXT"
  content = "\"v=DMARC1; p=none; rua=mailto:5832bb25ee5b43858bbdc5b6478a797c@dmarc-reports.cloudflare.net\""
  ttl     = 1
  proxied = false
}
