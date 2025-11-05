set shell := ["bash", "-eu", "-o", "pipefail", "-c"]

CORE_COMPOSE := "docker compose -p core"

default:
  just --list

netbird-setup:
    chmod +x ./core/netbird/clone_latest.sh
    if [ ! -d netbird-repo ]; then \
    ./core/netbird/clone_latest.sh; \
    fi
    cp core/netbird/setup.env       netbird-repo/infrastructure_files/setup.env
    cp -r netbird-repo/infrastructure_files core/netbird/infrastructure_files
    cd core/netbird/infrastructure_files && ./configure.sh
    # cd core/netbird/infrastructure_files/artifacts &&

core-up:
  {{CORE_COMPOSE}} up -d

core-down:
  {{CORE_COMPOSE}} down --remove-orphans

core-nuke:
  {{CORE_COMPOSE}} down -v --remove-orphans

core-logs:
  {{CORE_COMPOSE}} logs -f

core-ps:
  {{CORE_COMPOSE}} ps

core-pull:
  {{CORE_COMPOSE}} pull

net:
  docker network inspect net >/dev/null 2>&1 || docker network create net
