resource "random_password" "psql_server" {
  for_each = {
    for db in var.psql_server : db.name => db
  }

  length           = 32
  special          = true
  override_special = "_%#&-"
}
