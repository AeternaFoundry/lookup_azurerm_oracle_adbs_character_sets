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
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

