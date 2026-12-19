provider "radarr" {
  url     = "http://radarr.media.svc.cluster.local:7878"
  api_key = var.RADARR_API_KEY
}

provider "sonarr" {
  url     = "http://sonarr.media.svc.cluster.local:8989"
  api_key = var.SONARR_API_KEY
}

provider "sonarr" {
  alias   = "anime"
  url     = "http://sonarr-anime.media.svc.cluster.local:8989"
  api_key = var.SONARR_ANIME_API_KEY
}
