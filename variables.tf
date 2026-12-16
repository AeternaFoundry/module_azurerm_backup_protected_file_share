variable "backup_protected_file_shares" {
  description = <<EOT
Map of backup_protected_file_shares, attributes below
Required:
    - backup_policy_id
    - recovery_vault_name
    - resource_group_name
    - source_file_share_name
    - source_storage_account_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    backup_policy_id          = string
    recovery_vault_name       = string
    resource_group_name       = string
    source_file_share_name    = string
    source_storage_account_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.backup_protected_file_shares : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.backup_protected_file_shares : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.backup_protected_file_shares : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.backup_protected_file_shares : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.backup_protected_file_shares : (
        can(regex("^(/[^/]+/[^/]+)+$", v.source_storage_account_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.backup_protected_file_shares : (
        (can(regex("^[0-9a-z-]+$", v.source_file_share_name))) && (length(v.source_file_share_name) >= 3 && length(v.source_file_share_name) <= 63) && (!can(regex("^-", v.source_file_share_name))) && (!can(regex("[-]{2,}", v.source_file_share_name)))
      )
    ])
    error_message = "all of: only lowercase alphanumeric characters and hyphens allowed; must be between 3 and 63 characters; cannot begin with a hyphen; does not allow consecutive hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.backup_protected_file_shares : (
        can(regex("^(/[^/]+/[^/]+)+$", v.backup_policy_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

