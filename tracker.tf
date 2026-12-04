# The tracker is archived (Vikunja replaced it, ADR 0039); its labels stay on the issues, out of Terraform.
removed {
  from = github_issue_labels.tracker

  lifecycle {
    destroy = false
  }
}
