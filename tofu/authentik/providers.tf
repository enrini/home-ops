provider "authentik" {
  url   = "http://authentik-server.security.svc.cluster.local"
  token = var.AUTHENTIK_BOOTSTRAP_TOKEN
}

provider "kubernetes" {}
