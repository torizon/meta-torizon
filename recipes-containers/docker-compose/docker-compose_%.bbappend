PACKAGECONFIG:remove = "docker-plugin"

# Compose moved its Go module to github.com/docker/compose/v5 in 5.0.0, but
# meta-virtualization still points the version ldflag at /v2, so
# 'docker compose version' reports "dev". Drop once the fix is in the pinned
# meta-virtualization.
# Upstream-Status: Submitted [https://lists.yoctoproject.org/g/meta-virtualization/message/10259]
COMPOSE_PKG = "github.com/docker/compose/v5"
