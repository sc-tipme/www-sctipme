output "pages_preview_url" {
  value       = "https://${cloudflare_pages_project.site.name}.pages.dev"
  description = "URL par défaut Cloudflare Pages"
}
output "custom_domain_url" {
  value       = "https://${var.domain_name}"
  description = "URL du domaine personnalisé du Worker Astro"
}
