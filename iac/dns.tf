# Additional DNS records currently configured on the Cloudflare zone.
# The apex/www AAAA records are read-only and managed by the Workers custom
# domains in runtime.tf, so they are intentionally not declared again here.

resource "cloudflare_dns_record" "google_site_verification_primary" {
  zone_id = var.cloudflare_zone_id
  name    = var.domain_name
  type    = "TXT"
  content = "\"google-site-verification=uGvH9pNZ3uRG54ZKYFIdn0p2TNf_c4ybMi6Ba0kBwm8\""
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "google_site_verification_secondary" {
  zone_id = var.cloudflare_zone_id
  name    = var.domain_name
  type    = "TXT"
  content = "\"google-site-verification=syNiee5Yk0wNijF1VNqyT44o7iU4xlGJqmngq_cN7U0\""
  ttl     = 1
  proxied = false
}