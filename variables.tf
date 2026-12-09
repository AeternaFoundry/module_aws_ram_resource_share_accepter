variable "ram_resource_share_accepters" {
  description = <<EOT
Map of ram_resource_share_accepters, attributes below
Required:
    - share_arn
Optional:
    - region
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    share_arn = string
    region    = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

