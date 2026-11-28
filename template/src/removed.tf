removed {
  from = github_app_installation_repository.app

  lifecycle {
    destroy = false
  }
}
