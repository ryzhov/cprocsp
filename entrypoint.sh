#!/bin/sh

set -e

entrypoint_log() {
  if [ -z "${CPROCSP_ENTRYPOINT_QUIET_LOGS:-}" ]; then
    echo "$@"
  fi
}

if [ -n "${CPROCSP_LICENSE:-}" ]; then
  entrypoint_log "$0: Install license from environment var => CPROCSP_LICENSE"
  cpconfig -license -set "${CPROCSP_LICENSE}"
else
  entrypoint_log "$0: Use demo license mode"
fi

exec "$@"
