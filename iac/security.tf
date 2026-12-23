# ==============================================================================
# 1. ENREGISTREMENT DMARC (Correction de DMARC Record Error)
# ==============================================================================
/*
resource "cloudflare_dns_record" "dmarc" {
  zone_id = var.cloudflare_zone_id
  name    = "_dmarc"
  type    = "TXT"
  content = "v=DMARC1; p=none; rua=mailto:info@tipme.ca"
  ttl     = 300
}
*/

# ==============================================================================
# 2. ENTÊTES ET SÉCURITÉ SSL/TLS (Correction HSTS & Version TLS minimale)
# ==============================================================================
# Impose TLS 1.2 minimum et valide le certificat présenté à l'origine.
resource "cloudflare_zone_setting" "minimum_tls_version" {
  zone_id    = var.cloudflare_zone_id
  setting_id = "min_tls_version"
  value      = "1.2"
}

resource "cloudflare_zone_setting" "ssl_mode" {
  zone_id    = var.cloudflare_zone_id
  setting_id = "ssl"
  value      = "strict"
}

# Configuration du HSTS pour le domaine et ses sous-domaines (site, track, www)
/*
resource "cloudflare_zone_hold" "hsts" {
  # Ou utilisation de cloudflare_headers
  # Note: Dans le provider v5,
  # HSTS est souvent configuré via la ressource cloudflare_zone_settings_override ou les règles d'en-tête
}
*/

# Alternative moderne v5 pour HSTS via une règle d'en-tête (HTTP Response Header Modification)
/*
resource "cloudflare_ruleset" "security_headers" {
  zone_id     = var.cloudflare_zone_id
  name        = "Security Headers"
  description = "Activer HSTS pour corriger les recommandations de sécurité"
  kind        = "zone"
  phase       = "http_response_headers_transform"

  rules = [
    {
      action = "rewrite"
      action_parameters = {
        headers = {
          "Strict-Transport-Security" = {
            operation = "set"
            value     = "max-age=31536000; includeSubDomains; preload"
          }
        }
      }
      expression  = "true"
      description = "Enforce HSTS"
      enabled     = true
    }
  ]
}
*/

# ==============================================================================
# 3. FICHIER SECURITY.TXT (Correction Security.txt not configured)
# ==============================================================================
# Redirection ou règle de transformation vers le fichier security.txt géré via le Worker/Pages
/*
resource "cloudflare_ruleset" "security_txt_redirect" {
  zone_id     = var.cloudflare_zone_id
  name        = "Security TXT Rule"
  description = "Règle pour exposer la politique de sécurité"
  kind        = "zone"
  phase       = "http_request_transform"

  rules = [
    {
      action = "rewrite"
      action_parameters = {
        uri = {
          path = {
            value = "/.well-known/security.txt"
          }
        }
      }
      expression  = "http.request.uri.path == \"/security.txt\""
      description = "Rewrite /security.txt to /.well-known/security.txt"
      enabled     = true
    }
  ]
}
*/

# ==============================================================================
# 4. BOT FIGHT MODE ET AI LABYRINTH (Protection contre les robots)
# ==============================================================================
resource "cloudflare_bot_management" "bot_settings" {
  zone_id            = var.cloudflare_zone_id
  fight_mode         = true
  crawler_protection = "enabled" # AI Labyrinth
}

# ==============================================================================
# 5. OPTIMISATION DU CONTENU
# ==============================================================================
resource "cloudflare_ruleset" "content_minification" {
  zone_id     = var.cloudflare_zone_id
  name        = "Content Minification"
  description = "Minifier automatiquement les ressources CSS, HTML et JavaScript"
  kind        = "zone"
  phase       = "http_config_settings"

  rules = [
    {
      action = "set_config"
      action_parameters = {
        autominify = {
          css  = true
          html = true
          js   = true
        }
      }
      expression  = "true"
      description = "Enable automatic CSS, HTML and JavaScript minification"
      enabled     = true
    }
  ]
}

# ==============================================================================
# 6. DOMAINE CANONIQUE
# ==============================================================================
resource "cloudflare_ruleset" "www_to_apex_redirect" {
  zone_id     = var.cloudflare_zone_id
  name        = "Redirect www to apex"
  description = "Rediriger le domaine www vers le domaine canonique apex"
  kind        = "zone"
  phase       = "http_request_dynamic_redirect"

  rules = [
    {
      action = "redirect"
      action_parameters = {
        from_value = {
          target_url = {
            expression = "concat(\"https://${var.domain_name}\", http.request.uri.path)"
          }
          status_code           = 301
          preserve_query_string = true
        }
      }
      expression  = "http.host eq \"${local.site_domain_name}\""
      description = "Permanently redirect www to the apex domain"
      enabled     = true
    }
  ]
}