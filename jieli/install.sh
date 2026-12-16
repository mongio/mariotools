#!/usr/bin/env bash
# Provision JieLi tools for the M-VAVE FM-1 on an ephemeral Linux x86-64 runner.
set -euo pipefail
[[ $(uname -sm) == 'Linux x86_64' ]] || { echo 'Linux x86-64 required' >&2; exit 1; }
base=$(mktemp -d "${RUNNER_TEMP:-/tmp}/mario-jieli.XXXXXXXX")
trap 'rm -f -- "$base/toolchain.tar.xz"' EXIT
verify_jieli_digest() {
  (cd "$base" && printf '%s  %s\n' "$2" "$1" | sha256sum -c -)
}
download_jieli_file() {
  curl --proto '=https' --proto-redir '=https' -fsSL --retry 3 --connect-timeout 30 --max-time 240 "$1" -o "$base/$2"
}
version=20260730.1
archive="jieli-linux-toolchains-$version"
digest=a1545cddbc451a06bac43eb5cd96d831470c42a97c5c0b1f98879a20fc7647bd
if ! download_jieli_file "https://jl-update.oss-cn-shenzhen.aliyuncs.com/$archive.tar.xz" toolchain.tar.xz; then
  download_jieli_file 'https://pkgman.jieliapp.com/s/linux-toolchain' toolchain.tar.xz
fi
verify_jieli_digest toolchain.tar.xz "$digest"
tar -xJf "$base/toolchain.tar.xz" -C "$base"
tc="$base/$archive"
for tool in pi32v2/bin/clang pi32v2/bin/ld common/bin/objcopy common/bin/objdump; do
  test -x "$tc/$tool" || { echo "Missing executable: $tool" >&2; exit 1; }
done
tag=AC79NN_SDK_V1.2.1_2023-12-13
prefix=cpu/wl82/tools
url="https://gitee.com/Jieli-Tech/fw-AC79_AIoT_SDK/raw/$tag/$prefix"
mkdir -p "$base/sdk/$prefix/cfg"
sdk_file() {
  local dest="sdk/$prefix/$1"
  download_jieli_file "$url/$1" "$dest"
  verify_jieli_digest "$dest" "$2"
}
sdk_file 'uboot.boot' '4e3b4c220dc96641cb5a723f41e68ce41d5261ae9434bb33fbd7f2c59976ded4'
sdk_file 'cfg_tool.bin' '276579954f076886a6a7694f65dc71c034a63a2c204b76749065c0ac7b010d1b'
sdk_file 'cfg/eq_cfg_hw.bin' '41167491bffed4651750719c973d2758adeb9021a5670d02d6a53c85ed80ea7d'
printf 'JIELI_TOOLCHAIN=%s\nAC79_SDK=%s\n' "$tc" "$base/sdk" > "$base/paths.env"
if [[ -n ${GITHUB_ENV:-} ]]; then
  cat "$base/paths.env" >> "$GITHUB_ENV"
fi
cat "$base/paths.env"
