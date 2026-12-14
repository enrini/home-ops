resource "random_password" "qui_client_secret" {
  length  = 48
  special = false
}

resource "authentik_provider_oauth2" "qui" {
  name               = "Qui"
  client_id          = "qui"
  client_secret      = random_password.qui_client_secret.result
  client_type        = "confidential"
  grant_types        = ["authorization_code", "refresh_token"]
  authorization_flow = data.authentik_flow.default_authorization_flow.id
  invalidation_flow  = data.authentik_flow.default_invalidation_flow.id
  signing_key        = data.authentik_certificate_key_pair.generated.id
  property_mappings  = data.authentik_property_mapping_provider_scope.oidc.ids

  allowed_redirect_uris = [
    {
      matching_mode = "strict"
      url           = "https://qui.${var.SECRET_DOMAIN}/api/auth/oidc/callback"
    }
  ]
}

resource "authentik_application" "qui" {
  name               = "Qui"
  slug               = "qui"
  group              = "Media Management"
  protocol_provider  = authentik_provider_oauth2.qui.id
  meta_launch_url    = "https://qui.${var.SECRET_DOMAIN}"
  policy_engine_mode = "any"
}

resource "authentik_policy_binding" "qui_authentik_admins" {
  target = authentik_application.qui.uuid
  group  = data.authentik_group.authentik_admins.id
  order  = 0
}

resource "authentik_policy_binding" "qui_admins" {
  target = authentik_application.qui.uuid
  group  = authentik_group.admins.id
  order  = 1
}

resource "kubernetes_secret_v1" "qui_oidc" {
  metadata {
    name      = "qui-oidc-secret"
    namespace = "media"
  }

  data = {
    QUI__OIDC_CLIENT_ID     = authentik_provider_oauth2.qui.client_id
    QUI__OIDC_CLIENT_SECRET = authentik_provider_oauth2.qui.client_secret
  }
}
