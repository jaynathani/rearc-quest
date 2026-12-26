output "tfstate_bucket" {
  value = google_storage_bucket.state.name
}

output "registry_url" {
  value = "${var.region}-docker.pkg.dev/${var.project_id}/${google_artifact_registry_repository.quest.repository_id}"
}
