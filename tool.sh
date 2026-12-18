#!/usr/bin/env bash
set -euo pipefail

usage() {
  printf 'Usage: bash tool.sh [check [directory] | help]\n'
}

check_project() {
  local root="$1" file missing=0
  if [[ ! -d "$root" ]]; then
    printf 'Not a directory: %s\n' "$root" >&2
    return 2
  fi

  for file in tool.sh .gitignore README.md; do
    if [[ -f "$root/$file" && -r "$root/$file" && -s "$root/$file" ]]; then
      printf 'OK: %s\n' "$file"
    else
      printf 'Missing, unreadable, or empty: %s\n' "$file" >&2
      missing=1
    fi
  done
  return "$missing"
}

main() {
  case "${1:-check}" in
    check)
      if (( $# > 2 )); then usage >&2; return 2; fi
      check_project "${2:-.}"
      ;;
    help|-h|--help)
      if (( $# > 1 )); then usage >&2; return 2; fi
      usage
      ;;
    *) usage >&2; return 2 ;;
  esac
}

main "$@"
