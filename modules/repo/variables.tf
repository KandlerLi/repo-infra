variable "repository_name" {
  description = "Name of the GitHub repository"
  type        = string
}

variable "action_variables" {
  description = "Map of GitHub Actions variables to create"
  type        = map(string)
}

variable "action_secrets" {
  description = "Map of GitHub Actions secrets to create (name -> real secret value, looked up by the caller from its own sensitive variables). Unlike action_variables, never sourced from plain values in config.yml. Deliberately not marked sensitive itself -- for_each can't iterate a value Terraform considers wholesale sensitive, even though only the values (not the key names) actually are. Terraform still tracks each value's own sensitivity individually, as long as the caller's own values are themselves sensitive-marked. Currently unused by every repo in config.yml (see main.tf's own comment); kept as a generic mechanism for a future secret with no OIDC/Secrets-Manager equivalent."
  type        = map(string)
  default     = {}
}

variable "archived" {
  description = "Archive the repository (read-only on GitHub). Settings can no longer change once archived."
  type        = bool
  default     = false
}

variable "description" {
  description = "The repository's About text on GitHub. Null leaves it unmanaged."
  type        = string
  default     = null
}

variable "homepage_url" {
  description = "The repository's About website on GitHub. Null leaves it unmanaged."
  type        = string
  default     = null
}

variable "topics" {
  description = "The repository's About topics on GitHub. Null leaves them unmanaged."
  type        = list(string)
  default     = null
}

variable "visibility" {
  description = "GitHub repository visibility"
  type        = string
  default     = "public"

  validation {
    condition     = contains(["public", "private"], var.visibility)
    error_message = "visibility must be \"public\" or \"private\"."
  }
}

variable "branch_protection_enabled" {
  description = "Whether to apply the hardcoded branch-protection baseline (signed commits, PR-only merges, required status checks). False for backup-only mirrors with no CI and a single owner, where that baseline would only make routine pushes painful for no real benefit."
  type        = bool
  default     = true
}

variable "required_status_check_contexts" {
  description = "Required status check contexts for the default branch (workflow job/status names). Empty for repositories with no CI."
  type        = list(string)
  default     = []
}

variable "aws" {
  description = "Optional AWS deploy-role configuration for this repository. Omit (null) for repositories that don't deploy to AWS."
  type = object({
    state_key                = string
    extra_readable_role_arns = optional(list(string), [])
    # A JSON string: IAM statements are too heterogeneous for one Terraform object type.
    apply_policy_statements = optional(string, "[]")
    plan_policy_statements  = optional(string, "[]")
  })
  default = null
}

variable "oidc_provider_arn" {
  description = "ARN of the account-wide GitHub Actions OIDC provider"
  type        = string
}

variable "aws_account_id" {
  description = "AWS account ID hosting the deploy roles"
  type        = string
}

variable "github_owner" {
  description = "GitHub account/organization login used in the OIDC trust subject"
  type        = string
  default     = "KandlerLi"
}

variable "github_owner_id" {
  description = "Immutable numeric GitHub ID of the account/organization"
  type        = string
  default     = "24520951"
}

variable "extra_allowed_actions" {
  description = "Actions this repo may use on top of the shared allowlist in main.tf, e.g. \"owner/action@*\"."
  type        = list(string)
  default     = []
}
