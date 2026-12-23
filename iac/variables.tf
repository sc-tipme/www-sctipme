variable "cloudflare_account_id" {
  type        = string
  description = "Cloudflare account ID"
}

variable "cloudflare_zone_id" {
  type        = string
  description = "DNS Zone ID of the domain"
}

variable "domain_name" {
  type        = string
  description = "Complete domain name (ex: buildings.com or building.your-domain.com)"
}

variable "site_name" {
  type        = string
  description = "Cloudflare Pages site name"
}

variable "worker_name" {
  type        = string
  description = "Cloudflare Worker service name deployed by Wrangler"
  default     = "www-jmjouellet"
}
