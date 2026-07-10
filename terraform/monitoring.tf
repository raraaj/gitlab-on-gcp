resource "google_logging_metric" "gitlab_error_count" {
  name   = "gitlab-error-count"
  filter = "resource.type=\"k8s_container\" AND resource.labels.namespace_name=\"gitlab\" AND severity>=ERROR"

  metric_descriptor {
    metric_kind = "DELTA"
    value_type  = "INT64"
    unit        = "1"
  }
}

resource "google_monitoring_alert_policy" "gitlab_error_alert" {
  display_name = "GitLab Error Rate Alert"
  combiner      = "OR"

  conditions {
    display_name = "High error count in GitLab logs"
    condition_threshold {
      filter          = "resource.type=\"k8s_container\" AND metric.type=\"logging.googleapis.com/user/gitlab-error-count\""
      comparison      = "COMPARISON_GT"
      threshold_value = 10
      duration        = "300s"
      aggregations {
        alignment_period     = "300s"
        per_series_aligner   = "ALIGN_RATE"
        cross_series_reducer = "REDUCE_SUM"
      }
    }
  }

  notification_channels = []
}
