resource "radarr_notification_webhook" "silo" {
  name                             = "Silo"
  url                              = var.SILO_WEBHOOK_URL
  method                           = 1
  on_grab                          = false
  on_download                      = true
  on_upgrade                       = true
  on_rename                        = true
  on_movie_added                   = false
  on_movie_delete                  = true
  on_movie_file_delete             = true
  on_movie_file_delete_for_upgrade = true
  on_health_issue                  = false
  on_application_update            = false
  include_health_warnings          = false
}

resource "sonarr_notification_webhook" "silo_tv" {
  name                               = "Silo"
  url                                = var.SILO_WEBHOOK_URL
  method                             = 1
  on_grab                            = false
  on_download                        = true
  on_upgrade                         = true
  on_rename                          = true
  on_series_delete                   = true
  on_episode_file_delete             = true
  on_episode_file_delete_for_upgrade = true
  on_health_issue                    = false
  on_application_update              = false
  include_health_warnings            = false
}

resource "sonarr_notification_webhook" "silo_anime" {
  provider                           = sonarr.anime
  name                               = "Silo"
  url                                = var.SILO_WEBHOOK_URL
  method                             = 1
  on_grab                            = false
  on_download                        = true
  on_upgrade                         = true
  on_rename                          = true
  on_series_delete                   = true
  on_episode_file_delete             = true
  on_episode_file_delete_for_upgrade = true
  on_health_issue                    = false
  on_application_update              = false
  include_health_warnings            = false
}
