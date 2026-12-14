resource "authentik_provider_proxy" "sonarr_anime" {
  name               = "Sonarr Anime"
  mode               = "forward_single"
  external_host      = "https://sonarr-anime.${var.SECRET_DOMAIN}"
  authorization_flow = data.authentik_flow.default_authorization_flow.id
  invalidation_flow  = data.authentik_flow.default_invalidation_flow.id
}

resource "authentik_application" "sonarr_anime" {
  name               = "Sonarr Anime"
  slug               = "sonarr-anime"
  group              = "Media Management"
  protocol_provider  = authentik_provider_proxy.sonarr_anime.id
  meta_launch_url    = "https://sonarr-anime.${var.SECRET_DOMAIN}"
  policy_engine_mode = "any"
}

resource "authentik_policy_binding" "sonarr_anime_authentik_admins" {
  target = authentik_application.sonarr_anime.uuid
  group  = data.authentik_group.authentik_admins.id
  order  = 0
}

resource "authentik_policy_binding" "sonarr_anime_admins" {
  target = authentik_application.sonarr_anime.uuid
  group  = authentik_group.admins.id
  order  = 1
}

resource "authentik_outpost_provider_attachment" "sonarr_anime" {
  outpost           = data.authentik_outpost.embedded.id
  protocol_provider = authentik_provider_proxy.sonarr_anime.id
}
