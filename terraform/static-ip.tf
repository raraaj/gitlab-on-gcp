resource "google_compute_address" "gitlab_ip" {
  name   = "gitlab-static-ip"
  region = "europe-west1"
  address = "34.62.128.187"
}
