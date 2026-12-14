resource "authentik_provider_proxy" "bazarr" {
  name               = "Bazarr"
  mode               = "forward_single"
  external_host      = "https://bazarr.${var.SECRET_DOMAIN}"
  authorization_flow = data.authentik_flow.default_authorization_flow.id
  invalidation_flow  = data.authentik_flow.default_invalidation_flow.id
}

resource "authentik_application" "bazarr" {
  name               = "Bazarr"
  slug               = "bazarr"
  group              = "Media Management"
  protocol_provider  = authentik_provider_proxy.bazarr.id
  meta_launch_url    = "https://bazarr.${var.SECRET_DOMAIN}"
  policy_engine_mode = "any"
}

resource "authentik_policy_binding" "bazarr_authentik_admins" {
  target = authentik_application.bazarr.uuid
  group  = data.authentik_group.authentik_admins.id
  order  = 0
}

resource "authentik_policy_binding" "bazarr_admins" {
  target = authentik_application.bazarr.uuid
  group  = authentik_group.admins.id
  order  = 1
}

resource "authentik_outpost_provider_attachment" "bazarr" {
  outpost           = data.authentik_outpost.embedded.id
  protocol_provider = authentik_provider_proxy.bazarr.id
}
