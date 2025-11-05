# azure-infrastructure-data

## Tech stack

| Name | Version |
|------|---------|
| <a name="techstack_azure-cli"></a> [azure-cli](#techstack\_azure-cli) | 2.65.0 |
| <a name="techstack_pre-commit"></a> [pre-commit](#techstack\_pre-commit) | 4.0.1 |
| <a name="techstack_terraform"></a> [terraform](#techstack\_terraform) | 1.9.8 |
| <a name="techstack_terraform-docs"></a> [terraform-docs](#techstack\_terraform-docs) | 0.19.0 |
| <a name="techstack_tflint"></a> [tflint](#techstack\_tflint) | 0.53.0 |
| <a name="techstack_trivy"></a> [trivy](#techstack\_trivy) | 0.56.2 |
| <a name="techstack_bash"></a> [bash](#techstack\_bash) | 3.2.57 |

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | ~> 1.9.0 |
| <a name="requirement_azuread"></a> [azuread](#requirement\_azuread) | 3.0.2 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | 4.6.0 |
| <a name="requirement_random"></a> [random](#requirement\_random) | 3.6.3 |
| <a name="requirement_tfe"></a> [tfe](#requirement\_tfe) | 0.59.0 |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_ARM_CLIENT_ID"></a> [ARM\_CLIENT\_ID](#input\_ARM\_CLIENT\_ID) | Azure Client Id. | `string` | n/a | yes |
| <a name="input_ARM_CLIENT_SECRET"></a> [ARM\_CLIENT\_SECRET](#input\_ARM\_CLIENT\_SECRET) | Azure Client secret. | `string` | n/a | yes |
| <a name="input_ARM_SUBSCRIPTION_ID"></a> [ARM\_SUBSCRIPTION\_ID](#input\_ARM\_SUBSCRIPTION\_ID) | Azure Subscription Id. | `string` | n/a | yes |
| <a name="input_ARM_TENANT_ID"></a> [ARM\_TENANT\_ID](#input\_ARM\_TENANT\_ID) | Azure tenant Id. | `string` | n/a | yes |
| <a name="input_TFC_WORKSPACE_NAME"></a> [TFC\_WORKSPACE\_NAME](#input\_TFC\_WORKSPACE\_NAME) | The name of the workspace used in this run. | `string` | n/a | yes |
| <a name="input_TFE_TOKEN"></a> [TFE\_TOKEN](#input\_TFE\_TOKEN) | Terraform Cloud authentication token | `string` | n/a | yes |
| <a name="input_campaigns_app"></a> [campaigns\_app](#input\_campaigns\_app) | Name of application. | `string` | n/a | yes |
| <a name="input_cosmosdb"></a> [cosmosdb](#input\_cosmosdb) | CosmosDB parameters. | <pre>set(<br/>    object(<br/>      {<br/>        name                                  = string<br/>        offer_type                            = string<br/>        kind                                  = string<br/>        free_tier_enabled                     = bool<br/>        analytical_storage_enabled            = bool<br/>        automatic_failover_enabled            = bool<br/>        public_network_access_enabled         = bool<br/>        ip_range_filter                       = list(string)<br/>        is_virtual_network_filter_enabled     = bool<br/>        access_key_metadata_writes_enabled    = bool<br/>        network_acl_bypass_for_azure_services = bool<br/>        network_acl_bypass_ids                = list(string)<br/>        local_authentication_disabled         = bool<br/>        total_throughput_limit                = number<br/>        geo_location = set(<br/>          object(<br/>            {<br/>              location          = string<br/>              failover_priority = number<br/>              zone_redundant    = bool<br/>            }<br/>          )<br/>        )<br/>        virtual_network_rule = set(<br/>          object(<br/>            {<br/>              id                                   = string<br/>              ignore_missing_vnet_service_endpoint = bool<br/>            }<br/>          )<br/>        )<br/>        consistency_policy = set(<br/>          object(<br/>            {<br/>              consistency_level       = string<br/>              max_interval_in_seconds = number<br/>              max_staleness_prefix    = number<br/>            }<br/>          )<br/>        )<br/>        backup = object(<br/>          {<br/>            type                = string<br/>            interval_in_minutes = number<br/>            retention_in_hours  = number<br/>            storage_redundancy  = string<br/>          }<br/>        )<br/>        restore = set(<br/>          object(<br/>            {<br/>              source_cosmosdb_account_id = string<br/>              restore_timestamp_in_utc   = string #Datetime Format RFC 3339<br/>              database = set(<br/>                object(<br/>                  {<br/>                    name             = string<br/>                    collection_names = list(string)<br/>                  }<br/>                )<br/>              )<br/>            }<br/>          )<br/>        )<br/>        org         = string<br/>        instance    = string<br/>        criticality = string<br/>        cost_center = string<br/>      }<br/>    )<br/>  )</pre> | `null` | no |
| <a name="input_data_rg"></a> [data\_rg](#input\_data\_rg) | Data resource group name. | `string` | n/a | yes |
| <a name="input_demo"></a> [demo](#input\_demo) | Define if this Demo environment or not. | `bool` | n/a | yes |
| <a name="input_env"></a> [env](#input\_env) | Environment name alias: dev or prod. | `string` | n/a | yes |
| <a name="input_environment"></a> [environment](#input\_environment) | Environment name: development or production. | `string` | n/a | yes |
| <a name="input_location"></a> [location](#input\_location) | Azure region: e.g. westeurope. | <pre>object(<br/>    {<br/>      name         = string<br/>      display_name = string<br/>      short_name   = string<br/>    }<br/>  )</pre> | `null` | no |
| <a name="input_network_info"></a> [network\_info](#input\_network\_info) | Information about Networking in subscription. | <pre>object(<br/>    {<br/>      network_rg     = string<br/>      vnet           = string<br/>      app_subnet     = string<br/>      private_subnet = string<br/>      data_subnet    = string<br/>      public_subnet  = string<br/>      bastion_subnet = string<br/>      aks_subnet     = string<br/>      psql_subnet    = string<br/>    }<br/>  )</pre> | `null` | no |
| <a name="input_psql_server"></a> [psql\_server](#input\_psql\_server) | PostgreSQL Flexible Server parameters. | <pre>set(<br/>    object(<br/>      {<br/>        name             = string<br/>        create_mode      = string<br/>        version          = number<br/>        db_name          = string<br/>        db_collation     = string<br/>        db_charset       = string<br/>        aad_auth         = bool<br/>        pwd_auth         = bool<br/>        login            = string<br/>        public_access    = bool<br/>        zone             = string<br/>        storage          = number<br/>        sku              = string<br/>        backup_retention = number<br/>        geo_backup       = bool<br/>        maintenance_window = object(<br/>          {<br/>            day_of_week  = number<br/>            start_hour   = number<br/>            start_minute = number<br/>          }<br/>        )<br/>        org         = string<br/>        instance    = string<br/>        criticality = string<br/>        cost_center = string<br/>      }<br/>    )<br/>  )</pre> | n/a | yes |
| <a name="input_storage_account"></a> [storage\_account](#input\_storage\_account) | Azure Storage account for campaigns PostgreSQL. | <pre>set(<br/>    object(<br/>      {<br/>        name                              = string<br/>        account_kind                      = string<br/>        account_tier                      = string<br/>        account_replication_type          = string<br/>        cross_tenant_replication_enabled  = bool<br/>        access_tier                       = string<br/>        https_traffic_only_enabled        = bool<br/>        min_tls_version                   = string<br/>        allow_nested_items_to_be_public   = bool<br/>        shared_access_key_enabled         = bool<br/>        public_network_access_enabled     = bool<br/>        default_to_oauth_authentication   = bool<br/>        is_hns_enabled                    = bool<br/>        nfsv3_enabled                     = bool<br/>        large_file_share_enabled          = bool<br/>        infrastructure_encryption_enabled = bool<br/>        allowed_copy_scope                = string<br/>        sftp_enabled                      = bool<br/>        org                               = string<br/>        instance                          = string<br/>        criticality                       = string<br/>        cost_center                       = string<br/>      }<br/>    )<br/>  )</pre> | `null` | no |
| <a name="input_storage_rg"></a> [storage\_rg](#input\_storage\_rg) | Storage resource group name. | `string` | n/a | yes |
<!-- END_TF_DOCS -->
