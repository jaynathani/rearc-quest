resource "google_compute_network" "main" {
  name                    = "quest"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "main" {
  name          = "quest"
  network       = google_compute_network.main.id
  ip_cidr_range = "10.10.0.0/20"

  # Nodes reach Google services, like Artifact Registry, without internet access
  private_ip_google_access = true

  secondary_ip_range {
    range_name    = "pods"
    ip_cidr_range = "10.20.0.0/16"
  }

  secondary_ip_range {
    range_name    = "services"
    ip_cidr_range = "10.30.0.0/20"
  }
}

# Fixed public address for the load balancer
resource "google_compute_global_address" "ingress" {
  name = "quest-ingress"
}
