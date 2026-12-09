variable "bedrockagentcore_browsers" {
  description = <<EOT
Map of bedrockagentcore_browsers, attributes below
Required:
    - name
Optional:
    - description
    - execution_role_arn
    - region
    - tags
    - browser_signing (block):
        - enabled (required)
    - certificate (block):
        - location (optional, block):
            - secrets_manager (optional, block):
                - secret_arn (required)
    - enterprise_policy (block):
        - location (optional, block):
            - s3 (optional, block):
                - bucket (required)
                - prefix (required)
                - version_id (optional)
        - type (optional)
    - network_configuration (block):
        - network_mode (required)
        - vpc_config (optional, block):
            - security_groups (required)
            - subnets (required)
    - recording (block):
        - enabled (optional)
        - s3_location (optional, block):
            - bucket (required)
            - prefix (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    name               = string
    description        = optional(string)
    execution_role_arn = optional(string)
    region             = optional(string)
    tags               = optional(map(string))
    browser_signing = optional(list(object({
      enabled = bool
    })))
    certificate = optional(list(object({
      location = optional(list(object({
        secrets_manager = optional(list(object({
          secret_arn = string
        })))
      })))
    })))
    enterprise_policy = optional(list(object({
      location = optional(list(object({
        s3 = optional(list(object({
          bucket     = string
          prefix     = string
          version_id = optional(string)
        })))
      })))
      type = optional(string)
    })))
    network_configuration = optional(list(object({
      network_mode = string
      vpc_config = optional(list(object({
        security_groups = set(string)
        subnets         = set(string)
      })))
    })))
    recording = optional(list(object({
      enabled = optional(bool)
      s3_location = optional(list(object({
        bucket = string
        prefix = string
      })))
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
}

