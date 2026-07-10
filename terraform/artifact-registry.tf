resource "google_artifact_registry_repository" "gitlab_docker_repo" {
  location      = "europe-west1"
  repository_id = "gitlab-docker-repo"
  description   = "Docker images built by GitLab CI"
  format        = "DOCKER"
}

output "artifact_registry_url" {
  value = "europe-west1-docker.pkg.dev/${var.project_id}/${google_artifact_registry_repository.gitlab_docker_repo.repository_id}"
}
