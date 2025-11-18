variable "VERSION" {
  default = "v3.0.7"
}

// https://github.com/docker/metadata-action?tab=readme-ov-file#bake-definition
target "docker-metadata-action" {}

target "default" {
  inherits = ["docker-metadata-action"]
  name     = variant

  matrix = {
    ubuntu_version = ["22.04"]
    variant        = ["fdb", "gp", "mongo", "mysql", "pg", "redis", "sqlserver"]
  }

  args = {
    UBUNTU_VERSION = ubuntu_version
    VARIANT        = variant
    VERSION        = VERSION
  }

  tags = ["ghcr.io/sixcorners/wal-g:${variant}"]

  cache-to = [
    {
      type = "inline"
    }
  ]
  cache-from = [
    {
      type = "registry"
      ref  = "ghcr.io/sixcorners/wal-g:${variant}"
    }
  ]
}
