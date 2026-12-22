resource "authentik_provider_proxy" "changedetection" {
  name               = "ChangeDetection"
  mode               = "forward_single"
  external_host      = "https://changedetection.${var.SECRET_DOMAIN}"
  authorization_flow = data.authentik_flow.default_authorization_flow.id
  invalidation_flow  = data.authentik_flow.default_invalidation_flow.id
}

resource "authentik_application" "changedetection" {
  name               = "ChangeDetection"
  slug               = "changedetection"
  group              = "Home Automation"
  protocol_provider  = authentik_provider_proxy.changedetection.id
  meta_launch_url    = "https://changedetection.${var.SECRET_DOMAIN}"
  policy_engine_mode = "any"
}

resource "authentik_policy_binding" "changedetection_authentik_admins" {
  target = authentik_application.changedetection.uuid
  group  = data.authentik_group.authentik_admins.id
  order  = 0
}

resource "authentik_policy_binding" "changedetection_admins" {
  target = authentik_application.changedetection.uuid
  group  = authentik_group.admins.id
  order  = 1
}

resource "authentik_outpost_provider_attachment" "changedetection" {
  outpost           = data.authentik_outpost.embedded.id
  protocol_provider = authentik_provider_proxy.changedetection.id
}
