resource "seerr_main_settings" "main" {
  app_title         = "Seerr"
  application_url   = "https://requests.${var.SECRET_DOMAIN}"
  media_server_type = "plex"
}

resource "seerr_plex_settings" "plex" {
  ip      = "plex.media.svc.cluster.local"
  port    = 32400
  use_ssl = false
}

data "seerr_radarr_quality_profile" "movies" {
  url     = "http://radarr.media.svc.cluster.local:7878"
  api_key = var.RADARR_API_KEY
  name    = "HD Bluray + WEB"
}

resource "seerr_radarr_server" "movies" {
  name                 = "Radarr"
  hostname             = "radarr.media.svc.cluster.local"
  port                 = 7878
  api_key              = var.RADARR_API_KEY
  use_ssl              = false
  external_url         = "https://radarr.${var.SECRET_DOMAIN}"
  quality_profile_id   = data.seerr_radarr_quality_profile.movies.quality_profile_id
  quality_profile_name = "HD Bluray + WEB"
  active_directory     = "/data/media/movies"
  minimum_availability = "released"
  is_4k                = false
  is_default           = true
  enable_scan          = true
  sync_enabled         = true
}

data "seerr_sonarr_quality_profile" "tv" {
  url     = "http://sonarr.media.svc.cluster.local:8989"
  api_key = var.SONARR_API_KEY
  name    = "WEB-1080p"
}

resource "seerr_sonarr_server" "tv" {
  name                  = "Sonarr"
  hostname              = "sonarr.media.svc.cluster.local"
  port                  = 8989
  api_key               = var.SONARR_API_KEY
  use_ssl               = false
  external_url          = "https://sonarr.${var.SECRET_DOMAIN}"
  quality_profile_id    = data.seerr_sonarr_quality_profile.tv.quality_profile_id
  quality_profile_name  = "WEB-1080p"
  active_directory      = "/data/media/tv"
  is_4k                 = false
  is_default            = true
  enable_scan           = true
  enable_season_folders = true
  sync_enabled          = true
}

data "seerr_sonarr_quality_profile" "anime" {
  url     = "http://sonarr-anime.media.svc.cluster.local:8989"
  api_key = var.SONARR_ANIME_API_KEY
  name    = "[Anime] Remux-1080p"
}

resource "seerr_sonarr_server" "anime" {
  name                  = "Sonarr Anime"
  hostname              = "sonarr-anime.media.svc.cluster.local"
  port                  = 8989
  api_key               = var.SONARR_ANIME_API_KEY
  use_ssl               = false
  external_url          = "https://sonarr-anime.${var.SECRET_DOMAIN}"
  quality_profile_id    = data.seerr_sonarr_quality_profile.anime.quality_profile_id
  quality_profile_name  = "[Anime] Remux-1080p"
  active_directory      = "/data/media/anime"
  is_4k                 = false
  is_default            = false
  enable_scan           = true
  enable_season_folders = true
  sync_enabled          = true
}

resource "seerr_api_object" "initialize" {
  path          = "/api/v1/settings/initialize"
  create_method = "POST"
  read_method   = "POST"
  update_method = "POST"
  skip_delete   = true

  depends_on = [
    seerr_main_settings.main,
    seerr_plex_settings.plex,
    seerr_radarr_server.movies,
    seerr_sonarr_server.tv,
    seerr_sonarr_server.anime,
  ]
}
