variable "your_name" {
  description = "The name on your login card, e.g. student07."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9-]{3,20}$", var.your_name))
    error_message = "your_name must be 3-20 characters: lowercase letters, digits and hyphens only."
  }
}

variable "region" {
  description = "AWS region to build in. The workshop account allows Sydney only."
  type        = string
  default     = "ap-southeast-2"
}

variable "github_repo" {
  description = "Your GitHub repo as owner/repo."
  type        = string

  validation {
    condition     = can(regex("^[A-Za-z0-9-]+/[A-Za-z0-9._-]+$", var.github_repo))
    error_message = "github_repo must look like owner/repo, e.g. juandelacruz/c2c-workshop."
  }
}

variable "create_github_oidc_provider" {
  description = "An AWS account can have only ONE GitHub OIDC provider. The workshop account already has it (false). Using your own AWS account? Set true."
  type        = bool
  default     = false
}