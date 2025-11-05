#############################################################################################
#                                      Common Variables                                     #
#############################################################################################

variable "environment" {
  description = "Environment name: development or production."
  type        = string
}

variable "env" {
  description = "Environment name alias: dev or prod."
  type        = string
}

variable "location" {
  description = "Azure region: e.g. westeurope."
  type = object(
    {
      name         = string
      display_name = string
      short_name   = string
    }
  )
  default = null
}

variable "demo" {
  description = "Define if this Demo environment or not."
  type        = bool
}

variable "development_app" {
  description = "Name of application."
  type        = string
}

variable "TFC_WORKSPACE_NAME" {
  description = "The name of the workspace used in this run."
  type        = string
}

variable "TFE_TOKEN" {
  description = "Terraform Cloud authentication token"
  type        = string
}

variable "data_rg" {
  description = "Data resource group name."
  type        = string
}

variable "storage_rg" {
  description = "Storage resource group name."
  type        = string
}

variable "network_info" {
  description = "Information about Networking in subscription."
  type = object(
    {
      network_rg     = string
      vnet           = string
      app_subnet     = string
      private_subnet = string
      data_subnet    = string
      public_subnet  = string
      bastion_subnet = string
      aks_subnet     = string
      psql_subnet    = string
    }
  )
  default = null
}

variable "resource_group_data" {
  description = "Data resource group name."
  type        = string
}

#############################################################################################
#                                      Azure Variables                                      #
#############################################################################################

variable "ARM_TENANT_ID" {
  description = "Azure tenant Id."
  type        = string
}

variable "ARM_SUBSCRIPTION_ID" {
  description = "Azure Subscription Id."
  type        = string
}

variable "ARM_CLIENT_ID" {
  description = "Azure Client Id."
  type        = string
}

variable "ARM_CLIENT_SECRET" {
  description = "Azure Client secret."
  type        = string
}

#############################################################################################
#                                       Data Variables                                      #
#############################################################################################

variable "psql_server" {
  description = "PostgreSQL Flexible Server parameters."
  type = set(
    object(
      {
        name             = string
        create_mode      = string
        version          = number
        db_name          = string
        db_collation     = string
        db_charset       = string
        aad_auth         = bool
        pwd_auth         = bool
        login            = string
        public_access    = bool
        zone             = string
        storage          = number
        sku              = string
        backup_retention = number
        geo_backup       = bool
        maintenance_window = object(
          {
            day_of_week  = number
            start_hour   = number
            start_minute = number
          }
        )
        org         = string
        instance    = string
        criticality = string
        cost_center = string
      }
    )
  )
}

variable "cosmosdb" {
  description = "CosmosDB parameters."
  type = set(
    object(
      {
        name                                  = string
        offer_type                            = string
        kind                                  = string
        free_tier_enabled                     = bool
        analytical_storage_enabled            = bool
        automatic_failover_enabled            = bool
        public_network_access_enabled         = bool
        ip_range_filter                       = list(string)
        is_virtual_network_filter_enabled     = bool
        access_key_metadata_writes_enabled    = bool
        network_acl_bypass_for_azure_services = bool
        network_acl_bypass_ids                = list(string)
        local_authentication_disabled         = bool
        total_throughput_limit                = number
        geo_location = set(
          object(
            {
              location          = string
              failover_priority = number
              zone_redundant    = bool
            }
          )
        )
        virtual_network_rule = set(
          object(
            {
              id                                   = string
              ignore_missing_vnet_service_endpoint = bool
            }
          )
        )
        consistency_policy = set(
          object(
            {
              consistency_level       = string
              max_interval_in_seconds = number
              max_staleness_prefix    = number
            }
          )
        )
        backup = object(
          {
            type                = string
            interval_in_minutes = number
            retention_in_hours  = number
            storage_redundancy  = string
          }
        )
        restore = set(
          object(
            {
              source_cosmosdb_account_id = string
              restore_timestamp_in_utc   = string #Datetime Format RFC 3339
              database = set(
                object(
                  {
                    name             = string
                    collection_names = list(string)
                  }
                )
              )
            }
          )
        )
        org         = string
        instance    = string
        criticality = string
        cost_center = string
      }
    )
  )
  default = null
}

#############################################################################################
#                                     Storage Variables                                     #
#############################################################################################

variable "storage_account" {
  description = "Azure Storage account for campaigns PostgreSQL."
  type = set(
    object(
      {
        name                              = string
        account_kind                      = string
        account_tier                      = string
        account_replication_type          = string
        cross_tenant_replication_enabled  = bool
        access_tier                       = string
        https_traffic_only_enabled        = bool
        min_tls_version                   = string
        allow_nested_items_to_be_public   = bool
        shared_access_key_enabled         = bool
        public_network_access_enabled     = bool
        default_to_oauth_authentication   = bool
        is_hns_enabled                    = bool
        nfsv3_enabled                     = bool
        large_file_share_enabled          = bool
        infrastructure_encryption_enabled = bool
        allowed_copy_scope                = string
        sftp_enabled                      = bool
        org                               = string
        instance                          = string
        criticality                       = string
        cost_center                       = string
      }
    )
  )
  default = null
}
