#!/usr/bin/env bash
# Standalone provisioning for an ephemeral Linux x86-64 runner.
set -euo pipefail
[[ $(uname -sm) == 'Linux x86_64' ]] || { echo 'Linux x86-64 required' >&2; exit 1; }
base=$(mktemp -d "${RUNNER_TEMP:-/tmp}/mario-ghidra.XXXXXXXX")
trap 'rm -f -- "$base/ghidra.zip" "$base/java.tar.gz"' EXIT
download_ghidra_archive() {
  local url=$1 file=$2 hash=$3
  curl --proto '=https' --proto-redir '=https' -fsSL --retry 3 --connect-timeout 30 --max-time 600 "$url" -o "$base/$file"
  (cd "$base" && printf '%s  %s\n' "$hash" "$file" | sha256sum -c -)
}
download_ghidra_archive 'https://github.com/NationalSecurityAgency/ghidra/releases/download/Ghidra_12.2_build/ghidra_12.2_PUBLIC_20261016.zip' ghidra.zip \
    '2c2cd776db3c1f6a097ba418922378ac3649cadd5e844a6f5f088ae628a7be67'
download_ghidra_archive 'https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jdk_x64_linux_hotspot_25.0.5.1_2.tar.gz' java.tar.gz \
    '760f91b22c3efc9bd1b64ff950598231be82928cc807e30691a0e7a2995a62c0'
mkdir "$base/jdk"
tar -xzf "$base/java.tar.gz" --strip-components=1 -C "$base/jdk"
unzip -q "$base/ghidra.zip" -d "$base"
home="$base/ghidra_12.2_PUBLIC"
headless="$home/support/analyzeHeadless"
test -x "$headless"
test -x "$home/ghidraRun"
test -x "$base/jdk/bin/java"
test -x "$base/jdk/bin/javac"
grep -Fx 'application.version=12.2' "$home/Ghidra/application.properties"
grep -E '^JAVA_VERSION="25\.' "$base/jdk/release"
{
  printf 'GHIDRA_HOME=%s\nGHIDRA_INSTALL_DIR=%s\nGHIDRA_HEADLESS=%s\n' "$home" "$home" "$headless"
  printf 'JAVA_HOME=%s\n' "$base/jdk"
} > "$base/paths.env"
if [[ -n ${GITHUB_ENV:-} ]]; then
  cat "$base/paths.env" >> "$GITHUB_ENV"
  printf '%s\n' "$base/jdk/bin" >> "${GITHUB_PATH:?}"
fi
cat "$base/paths.env"
