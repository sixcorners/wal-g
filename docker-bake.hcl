variable "VERSION" {
  default = "v3.0.7"
}

target "default" {
  name      = variant
  platforms = ["linux/amd64", "linux/arm64"]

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
