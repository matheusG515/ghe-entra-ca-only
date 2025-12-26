variable "tenant_id" {
  description = "Microsoft Entra ID tenant ID (GUID)."
  type        = string
}

variable "github_emu_app_client_id" {
  description = "Application (client) ID for the GitHub EMU enterprise app to target in Conditional Access."
  type        = string
}

variable "included_group_ids" {
  description = "Group object IDs to INCLUDE in the CA policies (e.g., Developers group)."
  type        = list(string)
}

variable "excluded_group_ids" {
  description = "Group object IDs to EXCLUDE from the CA policies (e.g., Enterprise Owners/break-glass group)."
  type        = list(string)
  default     = []
}

variable "trusted_named_location_ids" {
  description = "Named Location IDs treated as trusted (excluded from the block policy). Personal: 1. Customer: office + VPN."
  type        = list(string)
  default     = []
}

# Allowed values: enabled, disabled, enabledForReportingButNotEnforced
variable "policy_state_mfa" {
  description = "State for MFA policy."
  type        = string
  default     = "enabledForReportingButNotEnforced"
}

variable "policy_state_compliant_device" {
  description = "State for compliant device policy."
  type        = string
  default     = "enabledForReportingButNotEnforced"
}

variable "policy_state_trusted_locations" {
  description = "State for trusted locations policy."
  type        = string
  default     = "enabledForReportingButNotEnforced"
}

variable "client_app_types" {
  description = "Client app types to apply policies to."
  type        = list(string)
  default     = ["browser", "mobileAppsAndDesktopClients"]
}

variable "require_hybrid_joined" {
  description = "If true, require compliant OR hybrid-joined. If false, require compliant only."
  type        = bool
  default     = false
}
