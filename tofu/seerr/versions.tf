terraform {
  required_version = ">= 1.6.0"

  required_providers {
    seerr = {
      source  = "josh-archer/seerr"
      version = "~> 2.4"
    }
  }
}
