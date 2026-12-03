variable "storage_share_directories" {
  description = <<EOT
Map of storage_share_directories, attributes below
Required:
    - name
    - storage_share_url
Optional:
    - metadata
EOT

  type = map(object({
    name              = string
    storage_share_url = string
    metadata          = optional(map(string))
  }))
  validation {
    condition = alltrue([
      for k, v in var.storage_share_directories : (
        (!can(regex("^\\.+$", v.name))) && (can(regex("^[^\"/\\:|<>*?]+(/[^\"\\:|<>*?]+)*$", v.name)))
      )
    ])
    error_message = "all of: must not only contain dots; must not contain following characters: \"\\:|<>*?"
  }
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

