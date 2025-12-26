resource "azuread_conditional_access_policy" "ghe_require_mfa" {
  display_name = "CA - GitHub EMU - Require MFA"
  state        = var.policy_state_mfa

  conditions {
    client_app_types = var.client_app_types

    users {
      included_groups = var.included_group_ids
      excluded_groups = var.excluded_group_ids
    }

    applications {
      included_applications = [var.github_emu_app_client_id]
    }
  }

  grant_controls {
    operator          = "OR"
    built_in_controls = ["mfa"]
  }
}

resource "azuread_conditional_access_policy" "ghe_require_compliant_device" {
  display_name = "CA - GitHub EMU - Require Compliant Device"
  state        = var.policy_state_compliant_device

  conditions {
    client_app_types = var.client_app_types

    users {
      included_groups = var.included_group_ids
      excluded_groups = var.excluded_group_ids
    }

    applications {
      included_applications = [var.github_emu_app_client_id]
    }
  }

  grant_controls {
    operator          = "OR"
    built_in_controls = local.device_controls
  }
}

resource "azuread_conditional_access_policy" "ghe_trusted_locations_only" {
  display_name = "CA - GitHub EMU - Trusted Locations Only"
  state        = var.policy_state_trusted_locations

  conditions {
    client_app_types = var.client_app_types

    users {
      included_groups = var.included_group_ids
      excluded_groups = var.excluded_group_ids
    }

    applications {
      included_applications = [var.github_emu_app_client_id]
    }

    locations {
      included_locations = ["All"]
      excluded_locations = var.trusted_named_location_ids
    }
  }

  grant_controls {
    operator          = "OR"
    built_in_controls = ["block"]
  }
}
