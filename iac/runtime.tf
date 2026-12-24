# Phase 2: Worker runtime, bindings, secrets and custom domain.
resource "cloudflare_workers_kv_namespace" "session" {
  account_id = var.cloudflare_account_id
  title      = "${var.worker_name}-session"
}

resource "cloudflare_workers_script" "site" {
  account_id     = var.cloudflare_account_id
  script_name    = var.worker_name
  main_module    = "worker.mjs"
  content_file   = fileexists("${path.module}/../dist/server/worker.mjs") ? "${path.module}/../dist/server/worker.mjs" : null
  content_sha256 = fileexists("${path.module}/../dist/server/worker.mjs") ? filesha256("${path.module}/../dist/server/worker.mjs") : null

  assets = {
    directory = "${path.module}/../dist/client"
  }

  bindings = [
    {
      name         = "SESSION"
      type         = "kv_namespace"
      namespace_id = cloudflare_workers_kv_namespace.session.id
    },
    {
      name = "IMAGES"
      type = "images"
    }
  ]

  depends_on = [resend_api_key.sender]
}

resource "cloudflare_workers_custom_domain" "apex_domain" {
  account_id = var.cloudflare_account_id
  hostname   = var.domain_name
  service    = var.worker_name
  zone_id    = var.cloudflare_zone_id

  depends_on = [cloudflare_workers_script.site]
}

resource "cloudflare_workers_custom_domain" "custom_domain" {
  account_id = var.cloudflare_account_id
  hostname   = local.site_domain_name
  service    = var.worker_name
  zone_id    = var.cloudflare_zone_id

  depends_on = [cloudflare_workers_script.site]
}
