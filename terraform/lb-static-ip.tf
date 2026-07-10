resource "google_compute_global_address" "gitlab_lb_ip" {
  name = "gitlab-lb-ip"
}

output "gitlab_lb_static_ip" {
  value = google_compute_global_address.gitlab_lb_ip.address
}
