resource "authentik_provider_proxy" "sabnzbd" {
  name               = "SABnzbd"
  mode               = "forward_single"
  external_host      = "https://sabnzbd.${var.SECRET_DOMAIN}"
  authorization_flow = data.authentik_flow.default_authorization_flow.id
  invalidation_flow  = data.authentik_flow.default_invalidation_flow.id
}

resource "authentik_application" "sabnzbd" {
  name               = "SABnzbd"
  slug               = "sabnzbd"
  group              = "Media Management"
  protocol_provider  = authentik_provider_proxy.sabnzbd.id
  meta_launch_url    = "https://sabnzbd.${var.SECRET_DOMAIN}"
  policy_engine_mode = "any"
}

resource "authentik_policy_binding" "sabnzbd_authentik_admins" {
  target = authentik_application.sabnzbd.uuid
  group  = data.authentik_group.authentik_admins.id
  order  = 0
}

resource "authentik_policy_binding" "sabnzbd_admins" {
  target = authentik_application.sabnzbd.uuid
  group  = authentik_group.admins.id
  order  = 1
}

resource "authentik_outpost_provider_attachment" "sabnzbd" {
  outpost           = data.authentik_outpost.embedded.id
  protocol_provider = authentik_provider_proxy.sabnzbd.id
}
