resource "random_password" "home_assistant_client_secret" {
  length  = 48
  special = false
}

resource "authentik_provider_oauth2" "home_assistant" {
  name               = "Home Assistant"
  client_id          = "home-assistant"
  client_secret      = random_password.home_assistant_client_secret.result
  client_type        = "confidential"
  grant_types        = ["authorization_code", "refresh_token"]
  authorization_flow = data.authentik_flow.default_authorization_flow.id
  invalidation_flow  = data.authentik_flow.default_invalidation_flow.id
  signing_key        = data.authentik_certificate_key_pair.generated.id
  property_mappings  = data.authentik_property_mapping_provider_scope.oidc.ids

  allowed_redirect_uris = [
    {
      matching_mode = "strict"
      url           = "https://home-assistant.${var.SECRET_DOMAIN}/auth/oidc/callback"
    }
  ]
}

resource "authentik_application" "home_assistant" {
  name               = "Home Assistant"
  slug               = "home-assistant"
  group              = "Home Automation"
  protocol_provider  = authentik_provider_oauth2.home_assistant.id
  meta_launch_url    = "https://home-assistant.${var.SECRET_DOMAIN}"
  policy_engine_mode = "any"
}

resource "authentik_policy_binding" "home_assistant_authentik_admins" {
  target = authentik_application.home_assistant.uuid
  group  = data.authentik_group.authentik_admins.id
  order  = 0
}

resource "authentik_policy_binding" "home_assistant_admins" {
  target = authentik_application.home_assistant.uuid
  group  = authentik_group.admins.id
  order  = 1
}

resource "authentik_policy_binding" "home_assistant_family" {
  target = authentik_application.home_assistant.uuid
  group  = authentik_group.family.id
  order  = 2
}

resource "kubernetes_secret_v1" "home_assistant_oidc" {
  metadata {
    name      = "home-assistant-oidc-secret"
    namespace = "home-automation"
  }

  data = {
    HASS_OIDC_CLIENT_ID     = authentik_provider_oauth2.home_assistant.client_id
    HASS_OIDC_CLIENT_SECRET = authentik_provider_oauth2.home_assistant.client_secret
  }
}
