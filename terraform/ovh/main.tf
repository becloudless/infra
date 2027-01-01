terraform {
  required_version = "1.11.14"

  backend "kubernetes" {
    secret_suffix = "state-ovh"
    namespace     = "terraform"
    config_path   = "../../.kube/bcl.config"
  }

  required_providers {
    ovh = {
      source  = "ovh/ovh"
      version = "2.12.0"
    }
    dns = {
      source  = "hashicorp/dns"
      version = "3.6.2"
    }
    sops = {
      source  = "carlpett/sops"
      version = "1.3.0"
    }
  }
}

# an OAuth2 client of the OVH account owning bcl.tf, restricted by an IAM policy to the bcl.tf zone (created outside this repo)
data "sops_file" "creds" {
  source_file = "creds.enc.yaml"
}

provider "ovh" {
  endpoint      = "ovh-eu"
  client_id     = data.sops_file.creds.data["client_id"]
  client_secret = data.sops_file.creds.data["client_secret"]
}
