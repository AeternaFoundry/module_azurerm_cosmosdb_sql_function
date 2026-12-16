variable "cosmosdb_sql_functions" {
  description = <<EOT
Map of cosmosdb_sql_functions, attributes below
Required:
    - body
    - container_id
    - name
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    body         = string
    container_id = string
    name         = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_sql_functions : (
        can(regex("^(/[^/]+/[^/]+)+$", v.container_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_sql_functions : (
        length(v.body) > 0
      )
    ])
    error_message = "must not be empty"
  }
}

