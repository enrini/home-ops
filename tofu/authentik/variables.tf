variable "AUTHENTIK_TOKEN" {
  type      = string
  sensitive = true
}

variable "SECRET_DOMAIN" {
  type = string
}

variable "GRAFANA_CLIENT_ID" {
  type      = string
  sensitive = true
}

variable "GRAFANA_CLIENT_SECRET" {
  type      = string
  sensitive = true
}
