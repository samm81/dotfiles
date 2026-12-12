#!/bin/sh
# unofficial POSIX shell strict mode
set -o errexit
set -o nounset

IFS=$(printf '\n\t')

[ "${TRACE:-0}" = "1" ] && set -o xtrace

log() {
  echo "${1:?missing log message}"
}

archives_dir="${HOME}/archives"

main() {
  log 'starting'

  if command -v on-mobile-data > /dev/null 2>&1 && on-mobile-data; then
    log 'on mobile data, skipping...'
    exit 1
  fi

  if [ ! -d "$archives_dir" ]; then
    log "failed: directory ${archives_dir} does not exist"
    exit 1
  fi

  if ! cd "$archives_dir"; then
    log "failed: cannot enter ${archives_dir}"
    exit 1
  fi

  if ./sync.bash; then
    log 'success'
  else
    log 'failed'
    exit 1
  fi
}

main "$@"

exit 0
