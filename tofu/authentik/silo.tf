resource "random_password" "silo_client_secret" {
  length  = 48
  special = false
}

resource "authentik_provider_oauth2" "silo" {
  name               = "Silo"
  client_id          = "silo"
  client_secret      = random_password.silo_client_secret.result
  client_type        = "confidential"
  grant_types        = ["authorization_code", "refresh_token"]
  authorization_flow = data.authentik_flow.default_authorization_flow.id
  invalidation_flow  = data.authentik_flow.default_invalidation_flow.id
  signing_key        = data.authentik_certificate_key_pair.generated.id
  property_mappings  = data.authentik_property_mapping_provider_scope.oidc.ids

  allowed_redirect_uris = [
    {
      matching_mode = "strict"
      url           = "https://silo.${var.SECRET_DOMAIN}/api/v2/auth/oauth/callback"
    }
  ]
}

resource "authentik_application" "silo" {
  name               = "Silo"
  slug               = "silo"
  group              = "Media"
  protocol_provider  = authentik_provider_oauth2.silo.id
  meta_launch_url    = "https://silo.${var.SECRET_DOMAIN}"
  policy_engine_mode = "any"
}

resource "authentik_policy_binding" "silo_authentik_admins" {
  target = authentik_application.silo.uuid
  group  = data.authentik_group.authentik_admins.id
  order  = 0
}

resource "authentik_policy_binding" "silo_admins" {
  target = authentik_application.silo.uuid
  group  = authentik_group.admins.id
  order  = 1
}

resource "authentik_policy_binding" "silo_family" {
  target = authentik_application.silo.uuid
  group  = authentik_group.family.id
  order  = 2
}

resource "kubernetes_secret_v1" "silo_oidc" {
  metadata {
    name      = "silo-oidc-secret"
    namespace = "media"
  }

  data = {
    SILO_OIDC_CLIENT_ID     = authentik_provider_oauth2.silo.client_id
    SILO_OIDC_CLIENT_SECRET = authentik_provider_oauth2.silo.client_secret
  }
}
