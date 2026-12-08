
variable "region" {
  description = "AWS region"
  type        = string
  default     = "eu-north-1"
}

variable "environment" {
  description = "Deployment environment"
  type        = string

  validation {
    condition = contains(
      ["dev", "stg", "prod"],
      var.environment
    )
    error_message = "Environment must be dev, stg, or prod."
  }
}
