resource "authentik_provider_proxy" "sonarr" {
  name               = "Sonarr"
  mode               = "forward_single"
  external_host      = "https://sonarr.${var.SECRET_DOMAIN}"
  authorization_flow = data.authentik_flow.default_authorization_flow.id
  invalidation_flow  = data.authentik_flow.default_invalidation_flow.id
}

resource "authentik_application" "sonarr" {
  name               = "Sonarr"
  slug               = "sonarr"
  group              = "Media Management"
  protocol_provider  = authentik_provider_proxy.sonarr.id
  meta_launch_url    = "https://sonarr.${var.SECRET_DOMAIN}"
  policy_engine_mode = "any"
}

resource "authentik_policy_binding" "sonarr_authentik_admins" {
  target = authentik_application.sonarr.uuid
  group  = data.authentik_group.authentik_admins.id
  order  = 0
}

resource "authentik_policy_binding" "sonarr_admins" {
  target = authentik_application.sonarr.uuid
  group  = authentik_group.admins.id
  order  = 1
}

resource "authentik_outpost_provider_attachment" "sonarr" {
  outpost           = data.authentik_outpost.embedded.id
  protocol_provider = authentik_provider_proxy.sonarr.id
}
