resource "google_artifact_registry_repository" "quest" {
  repository_id = "quest"
  location      = var.region
  format        = "DOCKER"

  docker_config {
    immutable_tags = true
  }

  depends_on = [google_project_service.enabled]
}
