resource "google_container_cluster" "gitlab_gke" {
  name     = "gitlab-gke-cluster"
  location = "europe-west1-b"

  remove_default_node_pool = true
  initial_node_count       = 1

  network    = google_compute_network.vpc.name
  subnetwork = google_compute_subnetwork.subnet_prod.name

  lifecycle {
    ignore_changes = [
      node_config,
      initial_node_count,
      dns_config,
      remove_default_node_pool,
    ]
  }
}

resource "google_container_node_pool" "gitlab_nodes" {
  name       = "gitlab-node-pool"
  cluster    = google_container_cluster.gitlab_gke.name
  location   = "europe-west1-b"
  node_count = 2

  node_config {
    machine_type = "e2-standard-2"
    disk_size_gb = 50
    disk_type    = "pd-standard"
    image_type   = "COS_CONTAINERD"
    tags         = ["gitlab", "gke-node"]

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
