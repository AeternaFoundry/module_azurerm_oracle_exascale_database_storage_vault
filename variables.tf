variable "oracle_exascale_database_storage_vaults" {
  description = <<EOT
Map of oracle_exascale_database_storage_vaults, attributes below
Required:
    - additional_flash_cache_percentage
    - display_name
    - location
    - name
    - resource_group_name
    - zones
    - high_capacity_database_storage (block):
        - total_size_in_gb (required)
Optional:
    - description
    - tags
    - time_zone
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    additional_flash_cache_percentage = number
    display_name                      = string
    location                          = string
    name                              = string
    resource_group_name               = string
    zones                             = set(string)
    description                       = optional(string)
    tags                              = optional(map(string))
    time_zone                         = optional(string)
    high_capacity_database_storage = object({
      total_size_in_gb = number
    })
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.oracle_exascale_database_storage_vaults : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_exascale_database_storage_vaults : (
        (length(v.name) >= 1 && length(v.name) <= 255) && (can(regex("^[a-zA-Z_](?:[a-zA-Z0-9_]*(?:-[a-zA-Z0-9_]+)*-?)?$", v.name)))
      )
    ])
    error_message = "all of: must be between 1 and 255 characters; must begin with a letter or underscore (_), contain only letters, numbers, underscores (_) and cannot contain any consecutive hyphens (--)"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_exascale_database_storage_vaults : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_exascale_database_storage_vaults : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_exascale_database_storage_vaults : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_exascale_database_storage_vaults : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_exascale_database_storage_vaults : (
        v.additional_flash_cache_percentage >= 0 && v.additional_flash_cache_percentage <= 100
      )
    ])
    error_message = "must be between 0 and 100"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_exascale_database_storage_vaults : (
        (length(v.display_name) >= 1 && length(v.display_name) <= 255) && (can(regex("^[a-zA-Z_](?:[a-zA-Z0-9_]*(?:-[a-zA-Z0-9_]+)*-?)?$", v.display_name)))
      )
    ])
    error_message = "all of: must be between 1 and 255 characters; must begin with a letter or underscore (_), contain only letters, numbers, underscores (_) and cannot contain any consecutive hyphens (--)"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_exascale_database_storage_vaults : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_exascale_database_storage_vaults : (
        alltrue([for x in v.zones : length(x) > 0])
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

