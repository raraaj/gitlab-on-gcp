resource "google_compute_instance" "gitlab_vm" {
  name         = "gitlab-server"
  machine_type = "e2-standard-2"
  zone         = "europe-west1-b"
  tags         = ["gitlab"]

  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-2204-lts"
      size  = 60
      type  = "pd-balanced"
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.subnet_prod.id
    access_config {
      nat_ip = google_compute_address.gitlab_ip.address
      # External IP milega
    }
  }
}

output "gitlab_external_ip" {
  value = google_compute_instance.gitlab_vm.network_interface[0].access_config[0].nat_ip
}
