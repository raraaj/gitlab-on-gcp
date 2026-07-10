resource "google_container_node_pool" "runner_pool" {
  name       = "runner-pool"
  cluster    = google_container_cluster.gitlab_gke.name
  location   = "europe-west1-b"

  autoscaling {
    min_node_count = 0
    max_node_count = 3
  }

  node_config {
    machine_type = "e2-standard-2"
    disk_size_gb = 30
    disk_type    = "pd-standard"
    image_type   = "COS_CONTAINERD"
    tags         = ["gitlab", "runner-node"]

    oauth_scopes = [
      "https://www.googleapis.com/auth/devstorage.read_only",
      "https://www.googleapis.com/auth/logging.write",
      "https://www.googleapis.com/auth/monitoring",
      "https://www.googleapis.com/auth/service.management.readonly",
      "https://www.googleapis.com/auth/servicecontrol",
      "https://www.googleapis.com/auth/trace.append",
    ]
  }

  lifecycle {
    ignore_changes = [
      node_config,
      placement_policy,
      queued_provisioning,
    ]
  }
}
