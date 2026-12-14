#!/usr/bin/env bash
set -euo pipefail

# A retry can encounter one or both packages from a previous attempt.
registry_checksum() {
  curl -fsS --retry 3 "https://index.crates.io/cl/ap/$1" |
    jq -r --arg version "$VERSION" 'select(.vers == $version) | if .yanked then error("yanked release") else .cksum end'
}

verify_archive() {
  printf '%s  %s\n' "$2" "target/package/$1-$VERSION.crate" | sha256sum --check
}

packages=(clap-config-fallback-derive clap-config-fallback)
missing=()
for package in "${packages[@]}"; do
  checksum=$(registry_checksum "$package")
  if [[ -z "$checksum" ]]; then
    missing+=("$package")
  else
    verify_archive "$package" "$checksum"
  fi
done

case ${#missing[@]} in
  2) cargo publish --workspace --locked ;;
  1) cargo publish --locked -p "${missing[0]}" ;;
esac

# A successful upload can precede visibility in the sparse index.
for package in "${missing[@]}"; do
  for delay in 0 2 4 8 16 32; do
    sleep "$delay"
    checksum=$(registry_checksum "$package")
    if [[ -n "$checksum" ]]; then
      break
    fi
  done
  verify_archive "$package" "$checksum"
done

git push origin "$GITHUB_SHA:refs/tags/v$VERSION"
