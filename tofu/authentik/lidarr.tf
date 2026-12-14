resource "authentik_provider_proxy" "lidarr" {
  name               = "Lidarr"
  mode               = "forward_single"
  external_host      = "https://lidarr.${var.SECRET_DOMAIN}"
  authorization_flow = data.authentik_flow.default_authorization_flow.id
  invalidation_flow  = data.authentik_flow.default_invalidation_flow.id
}

resource "authentik_application" "lidarr" {
  name               = "Lidarr"
  slug               = "lidarr"
  group              = "Media Management"
  protocol_provider  = authentik_provider_proxy.lidarr.id
  meta_launch_url    = "https://lidarr.${var.SECRET_DOMAIN}"
  policy_engine_mode = "any"
}

resource "authentik_policy_binding" "lidarr_authentik_admins" {
  target = authentik_application.lidarr.uuid
  group  = data.authentik_group.authentik_admins.id
  order  = 0
}

resource "authentik_policy_binding" "lidarr_admins" {
  target = authentik_application.lidarr.uuid
  group  = authentik_group.admins.id
  order  = 1
}

resource "authentik_outpost_provider_attachment" "lidarr" {
  outpost           = data.authentik_outpost.embedded.id
  protocol_provider = authentik_provider_proxy.lidarr.id
}
