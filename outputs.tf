output "conditional_access_policy_ids" {
  value = {
    require_mfa            = azuread_conditional_access_policy.ghe_require_mfa.id
    require_compliant      = azuread_conditional_access_policy.ghe_require_compliant_device.id
    trusted_locations_only = azuread_conditional_access_policy.ghe_trusted_locations_only.id
  }
}
