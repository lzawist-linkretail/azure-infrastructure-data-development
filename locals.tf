locals {
  env_region = join("-", [var.env, var.location.short_name])
  common_tags = {
    "application::environment" = var.environment
    "application::env"         = var.env
    "terraform::managed"       = true
    "terraform::workspace"     = var.TFC_WORKSPACE_NAME
  }
}
