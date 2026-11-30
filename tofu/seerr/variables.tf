variable "SECRET_DOMAIN" {
  type = string
}

variable "PLEX_TOKEN" {
  type      = string
  sensitive = true
}

variable "RADARR_API_KEY" {
  type      = string
  sensitive = true
}

variable "SONARR_API_KEY" {
  type      = string
  sensitive = true
}

variable "SONARR_ANIME_API_KEY" {
  type      = string
  sensitive = true
}
