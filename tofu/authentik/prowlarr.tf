data "authentik_outpost" "embedded" {
  name = "authentik Embedded Outpost"
}

resource "authentik_provider_proxy" "prowlarr" {
  name               = "Prowlarr"
  mode               = "forward_single"
  external_host      = "https://prowlarr.${var.SECRET_DOMAIN}"
  authorization_flow = data.authentik_flow.default_authorization_flow.id
  invalidation_flow  = data.authentik_flow.default_invalidation_flow.id
}

resource "authentik_application" "prowlarr" {
  name               = "Prowlarr"
  slug               = "prowlarr"
  group              = "Media Management"
  protocol_provider  = authentik_provider_proxy.prowlarr.id
  meta_launch_url    = "https://prowlarr.${var.SECRET_DOMAIN}"
  policy_engine_mode = "any"
}

resource "authentik_policy_binding" "prowlarr_authentik_admins" {
  target = authentik_application.prowlarr.uuid
  group  = data.authentik_group.authentik_admins.id
  order  = 0
}

resource "authentik_policy_binding" "prowlarr_admins" {
  target = authentik_application.prowlarr.uuid
  group  = authentik_group.admins.id
  order  = 1
}

resource "authentik_outpost_provider_attachment" "prowlarr" {
  outpost           = data.authentik_outpost.embedded.id
  protocol_provider = authentik_provider_proxy.prowlarr.id
}
