# Internal IP for the Private Service Connect endpoint to Google APIs.
resource "google_compute_global_address" "google_apis" {
  count = local.google_apis_count

  name         = "${var.name}-google-apis"
  description  = "Private Service Connect address for Google APIs (${var.google_apis.bundle})"
  address_type = "INTERNAL"
  purpose      = "PRIVATE_SERVICE_CONNECT"
  network      = var.network
  address      = var.google_apis.ip_address
  labels       = var.labels

  # Clients and DNS records point at this IP; replacing it silently breaks them.
  # Trade-off: prevent_destroy can't be variable-driven, so disabling var.google_apis
  # needs `terraform state rm` first (see README, "Disabling a part").
  lifecycle {
    prevent_destroy = true
  }
}
