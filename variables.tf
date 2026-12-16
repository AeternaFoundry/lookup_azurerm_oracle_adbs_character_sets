variable "oracle_adbs_character_sets_lookup" {
  description = <<EOT
Map of oracle_adbs_character_sets_lookup, attributes below
Required:
    - location
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    location = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.oracle_adbs_character_sets_lookup : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
}

