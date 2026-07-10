resource "google_storage_bucket" "gitlab_registry" {
  name     = "gitlab-registry-${var.project_id}"
  location = "EU"
  force_destroy = true
}

resource "google_storage_bucket" "gitlab_artifacts" {
  name     = "gitlab-artifacts-${var.project_id}"
  location = "EU"
  force_destroy = true
}

resource "google_storage_bucket" "gitlab_uploads" {
  name     = "gitlab-uploads-${var.project_id}"
  location = "EU"
  force_destroy = true
}

resource "google_storage_bucket" "gitlab_lfs" {
  name     = "gitlab-lfs-${var.project_id}"
  location = "EU"
  force_destroy = true
}

resource "google_storage_bucket" "gitlab_packages" {
  name     = "gitlab-packages-${var.project_id}"
  location = "EU"
  force_destroy = true
}

resource "google_storage_bucket" "gitlab_backups" {
  name     = "gitlab-backups-${var.project_id}"
  location = "EU"
  force_destroy = true
}
