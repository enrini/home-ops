resource "authentik_provider_proxy" "radarr" {
  name               = "Radarr"
  mode               = "forward_single"
  external_host      = "https://radarr.${var.SECRET_DOMAIN}"
  authorization_flow = data.authentik_flow.default_authorization_flow.id
  invalidation_flow  = data.authentik_flow.default_invalidation_flow.id
}

resource "authentik_application" "radarr" {
  name               = "Radarr"
  slug               = "radarr"
  group              = "Media Management"
  protocol_provider  = authentik_provider_proxy.radarr.id
  meta_launch_url    = "https://radarr.${var.SECRET_DOMAIN}"
  policy_engine_mode = "any"
}

resource "authentik_policy_binding" "radarr_authentik_admins" {
  target = authentik_application.radarr.uuid
  group  = data.authentik_group.authentik_admins.id
  order  = 0
}

resource "authentik_policy_binding" "radarr_admins" {
  target = authentik_application.radarr.uuid
  group  = authentik_group.admins.id
  order  = 1
}

resource "authentik_outpost_provider_attachment" "radarr" {
  outpost           = data.authentik_outpost.embedded.id
  protocol_provider = authentik_provider_proxy.radarr.id
}
