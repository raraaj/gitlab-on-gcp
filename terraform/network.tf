# Custom VPC - production mein kabhi auto-mode use nahi karte
resource "google_compute_network" "vpc" {
  name                    = "gitlab-vpc"
  auto_create_subnetworks = false
}

# Prod subnet - Europe (jaise Espoo)
resource "google_compute_subnetwork" "subnet_prod" {
  name          = "subnet-prod"
  ip_cidr_range = "10.10.0.0/24"
  region        = "europe-west1"
  network       = google_compute_network.vpc.id
}

# DR subnet - India (jaise Bangalore DR)
resource "google_compute_subnetwork" "subnet_dr" {
  name          = "subnet-dr"
  ip_cidr_range = "10.20.0.0/24"
  region        = "asia-south1"
  network       = google_compute_network.vpc.id
}
