resource "authentik_application" "plex" {
  name               = "Plex"
  slug               = "plex"
  group              = "Media"
  meta_launch_url    = "https://plex.${var.SECRET_DOMAIN}"
  policy_engine_mode = "any"
}

resource "authentik_policy_binding" "plex_authentik_admins" {
  target = authentik_application.plex.uuid
  group  = data.authentik_group.authentik_admins.id
  order  = 0
}

resource "authentik_policy_binding" "plex_admins" {
  target = authentik_application.plex.uuid
  group  = authentik_group.admins.id
  order  = 1
}
