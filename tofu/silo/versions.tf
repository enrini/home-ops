terraform {
  required_version = ">= 1.6.0"

  required_providers {
    radarr = {
      source  = "devopsarr/radarr"
      version = "~> 2.5"
    }
    sonarr = {
      source  = "devopsarr/sonarr"
      version = "~> 3.6"
    }
  }
}
