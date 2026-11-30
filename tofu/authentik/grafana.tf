data "authentik_flow" "default_authorization_flow" {
  slug = "default-provider-authorization-implicit-consent"
}

data "authentik_flow" "default_invalidation_flow" {
  slug = "default-provider-invalidation-flow"
}

data "authentik_certificate_key_pair" "generated" {
  name = "authentik Self-signed Certificate"
}

data "authentik_property_mapping_provider_scope" "oidc" {
  managed_list = [
    "goauthentik.io/providers/oauth2/scope-openid",
    "goauthentik.io/providers/oauth2/scope-email",
    "goauthentik.io/providers/oauth2/scope-profile",
  ]
}

resource "authentik_provider_oauth2" "grafana" {
  name               = "Grafana"
  client_id          = var.GRAFANA_CLIENT_ID
  client_secret      = var.GRAFANA_CLIENT_SECRET
  client_type        = "confidential"
  grant_types        = ["authorization_code", "refresh_token"]
  authorization_flow = data.authentik_flow.default_authorization_flow.id
  invalidation_flow  = data.authentik_flow.default_invalidation_flow.id
  signing_key        = data.authentik_certificate_key_pair.generated.id
  property_mappings  = data.authentik_property_mapping_provider_scope.oidc.ids

  allowed_redirect_uris = [
    {
      matching_mode = "strict"
      url           = "https://grafana.${var.SECRET_DOMAIN}/login/generic_oauth"
    }
  ]
}

resource "authentik_application" "grafana" {
  name               = "Grafana"
  slug               = "grafana"
  group              = "Observability"
  protocol_provider  = authentik_provider_oauth2.grafana.id
  meta_launch_url    = "https://grafana.${var.SECRET_DOMAIN}"
  policy_engine_mode = "any"
}

resource "authentik_policy_binding" "grafana_authentik_admins" {
  target = authentik_application.grafana.uuid
  group  = data.authentik_group.authentik_admins.id
  order  = 0
}

resource "authentik_policy_binding" "grafana_admins" {
  target = authentik_application.grafana.uuid
  group  = authentik_group.admins.id
  order  = 1
}
