data "authentik_group" "authentik_admins" {
  name = "authentik Admins"
}

resource "authentik_group" "admins" {
  name         = "admins"
  is_superuser = true
}

resource "authentik_group" "family" {
  name         = "family"
  is_superuser = false
}
