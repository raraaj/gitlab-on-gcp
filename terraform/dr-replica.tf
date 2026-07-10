resource "google_sql_database_instance" "gitlab_db_replica" {
  name                 = "gitlab-db-replica"
  master_instance_name = google_sql_database_instance.gitlab_db.name
  region               = "asia-south1"
  database_version     = "POSTGRES_15"

  replica_configuration {
    failover_target = false
  }

  settings {
    tier              = "db-custom-1-3840"
    availability_type = "ZONAL"
    disk_size         = 20
    disk_type         = "PD_SSD"

    ip_configuration {
      ipv4_enabled    = false
      private_network = google_compute_network.vpc.id
    }
  }

  deletion_protection = false
}
