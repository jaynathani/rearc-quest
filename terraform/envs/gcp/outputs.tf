output "ingress_ip" {
  value = google_compute_global_address.ingress.address
}

output "cluster_name" {
  value = google_container_cluster.main.name
}
