terraform {
  cloud {
    hostname     = "app.terraform.io"
    organization = "link-retail"

    workspaces {
      tags = ["azure-infrastructure-data"]
    }
  }
}
