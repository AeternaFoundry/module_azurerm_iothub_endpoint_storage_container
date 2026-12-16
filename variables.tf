variable "iothub_endpoint_storage_containers" {
  description = <<EOT
Map of iothub_endpoint_storage_containers, attributes below
Required:
    - container_name
    - iothub_id
    - name
    - resource_group_name
Optional:
    - authentication_type
    - batch_frequency_in_seconds
    - connection_string
    - connection_string_key_vault_id (with connection_string_key_vault_secret_name, reads connection_string from Key Vault instead)
    - connection_string_key_vault_secret_name (with connection_string_key_vault_id, reads connection_string from Key Vault instead)
    - encoding
    - endpoint_uri
    - file_name_format
    - identity_id
    - max_chunk_size_in_bytes
    - subscription_id
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    container_name                          = string
    iothub_id                               = string
    name                                    = string
    resource_group_name                     = string
    authentication_type                     = optional(string)
    batch_frequency_in_seconds              = optional(number)
    connection_string                       = optional(string)
    connection_string_key_vault_id          = optional(string)
    connection_string_key_vault_secret_name = optional(string)
    encoding                                = optional(string)
    endpoint_uri                            = optional(string)
    file_name_format                        = optional(string)
    identity_id                             = optional(string)
    max_chunk_size_in_bytes                 = optional(number)
    subscription_id                         = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.iothub_endpoint_storage_containers : (
        (v.connection_string_key_vault_id == null) == (v.connection_string_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both connection_string_key_vault_id and connection_string_key_vault_secret_name, or neither"
  }
}

