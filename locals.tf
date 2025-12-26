locals {
  device_controls = var.require_hybrid_joined ? ["compliantDevice", "domainJoinedDevice"] : ["compliantDevice"]
}
