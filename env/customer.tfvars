tenant_id = "00000000-0000-0000-0000-000000000000"

github_emu_app_client_id = "00000000-0000-0000-0000-000000000000" # GitHub EMU app client ID

included_group_ids = [
  "00000000-0000-0000-0000-000000000000" # Developers group object ID
]

excluded_group_ids = [
  "00000000-0000-0000-0000-000000000000" # Owners/break-glass group object ID
]

trusted_named_location_ids = [
  "00000000-0000-0000-0000-000000000000", # Office named location ID
  "00000000-0000-0000-0000-000000000000"  # VPN named location ID
]

policy_state_mfa               = "enabledForReportingButNotEnforced"
policy_state_compliant_device  = "enabledForReportingButNotEnforced"
policy_state_trusted_locations = "enabledForReportingButNotEnforced"

require_hybrid_joined = false
