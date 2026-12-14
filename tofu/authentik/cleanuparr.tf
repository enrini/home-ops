resource "authentik_provider_proxy" "cleanuparr" {
  name               = "Cleanuparr"
  mode               = "forward_single"
  external_host      = "https://cleanuparr.${var.SECRET_DOMAIN}"
  authorization_flow = data.authentik_flow.default_authorization_flow.id
  invalidation_flow  = data.authentik_flow.default_invalidation_flow.id
}

resource "authentik_application" "cleanuparr" {
  name               = "Cleanuparr"
  slug               = "cleanuparr"
  group              = "Media Management"
  protocol_provider  = authentik_provider_proxy.cleanuparr.id
  meta_launch_url    = "https://cleanuparr.${var.SECRET_DOMAIN}"
  policy_engine_mode = "any"
}

resource "authentik_policy_binding" "cleanuparr_authentik_admins" {
  target = authentik_application.cleanuparr.uuid
  group  = data.authentik_group.authentik_admins.id
  order  = 0
}

resource "authentik_policy_binding" "cleanuparr_admins" {
  target = authentik_application.cleanuparr.uuid
  group  = authentik_group.admins.id
  order  = 1
}

resource "authentik_outpost_provider_attachment" "cleanuparr" {
  outpost           = data.authentik_outpost.embedded.id
  protocol_provider = authentik_provider_proxy.cleanuparr.id
}
