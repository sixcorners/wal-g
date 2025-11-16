target "default" {
  name      = variant
  platforms = ["linux/amd64", "linux/arm64"]

  matrix = {
    variant        = ["fdb", "gp", "mongo", "mysql", "pg", "redis", "sqlserver"]
    ubuntu_version = ["24.04"]
  }

  args = {
    VARIANT        = variant
    UBUNTU_VERSION = ubuntu_version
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
