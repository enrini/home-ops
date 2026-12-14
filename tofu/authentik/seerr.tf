resource "authentik_application" "seerr" {
  name               = "Seerr"
  slug               = "seerr"
  group              = "Media"
  meta_launch_url    = "https://requests.${var.SECRET_DOMAIN}"
  policy_engine_mode = "any"
}

resource "authentik_policy_binding" "seerr_authentik_admins" {
  target = authentik_application.seerr.uuid
  group  = data.authentik_group.authentik_admins.id
  order  = 0
}

resource "authentik_policy_binding" "seerr_admins" {
  target = authentik_application.seerr.uuid
  group  = authentik_group.admins.id
  order  = 1
}
