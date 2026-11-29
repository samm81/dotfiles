#!/bin/sh
# unofficial POSIX shell strict mode
set -o errexit
set -o nounset

IFS=$(printf '\n\t')

[ "${TRACE:-0}" = "1" ] && set -o xtrace

log() {
  echo "${1:?missing log message}"
}

KOPIA_LOG_DIR="${HOME}/.cache/kopia"
main() {
  log 'starting'
  log "check \$KOPIA_LOG_DIR=\"${KOPIA_LOG_DIR:?missing KOPIA_LOG_DIR}\" for logs"

  if command -v on-mobile-data >/dev/null 2>&1 && on-mobile-data; then
    log "on mobile data, skipping..."
    exit 1
  fi

  if ! command -v kopia >/dev/null 2>&1; then
    log 'failed: kopia not found in PATH'
    exit 1
  fi

  if kopia snapshot create "${HOME}"; then
    log 'success'
  else
    log 'failed'
    exit 1
  fi
}

main "$@"

exit 0
