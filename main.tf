locals {
  cfg_path = "./config/${terraform.workspace}.json"
}

resource "null_resource" "seed_kinde" {
  triggers = {
    cfg_sha = filesha256(local.cfg_path)
  }

  provisioner "local-exec" {
    command = "node ./scripts/kinde-seed.mjs"
    environment = {
      KINDE_ENV          = terraform.workspace
      KINDE_DOMAIN       = var.kinde_domain
      KINDE_AUDIENCE     = var.kinde_audience
      KINDE_CLIENT_ID    = var.kinde_client_id
      KINDE_CLIENT_SECRET= var.kinde_client_secret
      KINDE_SCOPES       = var.kinde_scopes
      CONFIG_PATH        = local.cfg_path
    }
  }
}

