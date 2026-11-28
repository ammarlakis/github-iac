locals {
  defaults_files = concat(
    tolist(fileset("${path.module}/../data", "repositories/_defaults.yaml")),
    tolist(fileset("${path.module}/../data", "defaults.yaml"))
  )
}

data "jsonschema_validator" "defaults" {
  for_each = toset(local.defaults_files)
  document = "${path.module}/../data/${each.value}"
  schema   = "${path.module}/../schemas/repository-defaults.schema.json"

  lifecycle {
    precondition {
      condition     = length(local.defaults_files) == 1
      error_message = "Both defaults files exist. Move your settings into data/repositories/_defaults.yaml and remove data/defaults.yaml."
    }
  }
}

data "jsonschema_validator" "preset" {
  for_each = fileset("${path.module}/../data/presets", "*.yaml")
  document = "${path.module}/../data/presets/${each.key}"
  schema   = "${path.module}/../schemas/repository-preset.schema.json"
}

data "jsonschema_validator" "repository" {
  for_each = setsubtract(fileset("${path.module}/../data/repositories", "*.yaml"), ["_defaults.yaml"])
  document = "${path.module}/../data/repositories/${each.key}"
  schema   = "${path.module}/../schemas/repository.schema.json"
}
