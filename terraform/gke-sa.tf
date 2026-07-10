resource "google_service_account" "gitlab_gcs_sa" {
  account_id   = "gitlab-gcs-access"
  display_name = "GitLab GCS Access SA"
}

resource "google_project_iam_member" "gitlab_gcs_admin" {
  project = var.project_id
  role    = "roles/storage.objectAdmin"
  member  = "serviceAccount:${google_service_account.gitlab_gcs_sa.email}"
}

resource "google_service_account_key" "gitlab_gcs_key" {
  service_account_id = google_service_account.gitlab_gcs_sa.name
}

output "gcs_sa_key" {
  value     = google_service_account_key.gitlab_gcs_key.private_key
  sensitive = true
}
