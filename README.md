# Entra Conditional Access for GitHub EMU (Terraform — CA Policies Only)

This Terraform package creates **three Microsoft Entra Conditional Access (CA) policies** for **GitHub Enterprise Managed Users (EMU)**.

It intentionally does **not**:
- create or manage groups
- create or manage named locations
- import or adopt existing CA policies

All tenant-specific details are provided via `env/*.tfvars`, making this package portable across environments.

---

## What this creates

1. **CA - GitHub EMU - Require MFA**
2. **CA - GitHub EMU - Require Compliant Device**
3. **CA - GitHub EMU - Trusted Locations Only**
   - Blocks access from all locations **except** the named locations you specify

All policies target the GitHub EMU enterprise application.

---

## Repository layout

```
.
├── conditional_access.tf
├── variables.tf
├── providers.tf
├── versions.tf
├── locals.tf
├── outputs.tf
└── env/
    ├── personal.tfvars
    └── customer.tfvars
```

---

## Required inputs (IDs to swap in tfvars)

### Tenant ID
```hcl
tenant_id = "<TENANT_GUID>"
```

### GitHub EMU Application (client) ID
```hcl
github_emu_app_client_id = "<APPLICATION_CLIENT_ID>"
```

⚠️ Use the **Application (client) ID**, not the service principal object ID.

### Included group IDs
```hcl
included_group_ids = ["<GROUP_OBJECT_ID>"]
```

### Excluded group IDs
```hcl
excluded_group_ids = ["<GROUP_OBJECT_ID>"]
```

### Trusted named location IDs
```hcl
trusted_named_location_ids = [
  "<NAMED_LOCATION_ID_1>",
  "<NAMED_LOCATION_ID_2>"
]
```

Retrieve named location IDs:
```bash
az rest --method GET   --url "https://graph.microsoft.com/v1.0/identity/conditionalAccess/namedLocations"   --query "value[].{name:displayName,id:id}" -o tsv
```

---

## Policy states
```hcl
policy_state_mfa               = "enabledForReportingButNotEnforced"
policy_state_compliant_device  = "enabledForReportingButNotEnforced"
policy_state_trusted_locations = "enabledForReportingButNotEnforced"
```

---

## Device requirement behavior
```hcl
require_hybrid_joined = true
```

---

## Mature Terraform workflow

```bash
az login --tenant <TENANT_GUID>
terraform init
terraform fmt -check
terraform validate
mkdir -p plans
terraform plan -var-file=env/personal.tfvars -out=plans/personal.tfplan
terraform show plans/personal.tfplan
terraform apply plans/personal.tfplan
```

---

## Outputs
- `require_mfa`
- `require_compliant`
- `trusted_locations_only`
