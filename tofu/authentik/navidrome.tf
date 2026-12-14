resource "authentik_application" "navidrome" {
  name               = "Navidrome"
  slug               = "navidrome"
  group              = "Media"
  meta_launch_url    = "https://music.${var.SECRET_DOMAIN}"
  policy_engine_mode = "any"
}

resource "authentik_policy_binding" "navidrome_authentik_admins" {
  target = authentik_application.navidrome.uuid
  group  = data.authentik_group.authentik_admins.id
  order  = 0
}

resource "authentik_policy_binding" "navidrome_admins" {
  target = authentik_application.navidrome.uuid
  group  = authentik_group.admins.id
  order  = 1
}
