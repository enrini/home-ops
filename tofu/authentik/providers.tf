provider "authentik" {
  url   = "http://authentik-server.security.svc.cluster.local"
  token = var.AUTHENTIK_TOKEN
}

provider "kubernetes" {}
