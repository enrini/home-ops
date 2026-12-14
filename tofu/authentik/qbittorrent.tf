resource "authentik_provider_proxy" "qbittorrent" {
  name               = "qBittorrent"
  mode               = "forward_single"
  external_host      = "https://qbit.${var.SECRET_DOMAIN}"
  authorization_flow = data.authentik_flow.default_authorization_flow.id
  invalidation_flow  = data.authentik_flow.default_invalidation_flow.id
}

resource "authentik_application" "qbittorrent" {
  name               = "qBittorrent"
  slug               = "qbittorrent"
  group              = "Media Management"
  protocol_provider  = authentik_provider_proxy.qbittorrent.id
  meta_launch_url    = "https://qbit.${var.SECRET_DOMAIN}"
  policy_engine_mode = "any"
}

resource "authentik_policy_binding" "qbittorrent_authentik_admins" {
  target = authentik_application.qbittorrent.uuid
  group  = data.authentik_group.authentik_admins.id
  order  = 0
}

resource "authentik_policy_binding" "qbittorrent_admins" {
  target = authentik_application.qbittorrent.uuid
  group  = authentik_group.admins.id
  order  = 1
}

resource "authentik_outpost_provider_attachment" "qbittorrent" {
  outpost           = data.authentik_outpost.embedded.id
  protocol_provider = authentik_provider_proxy.qbittorrent.id
}
