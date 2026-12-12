#!/usr/bin/env bash
# 一键启动 Grub Designer（NixOS / dev-nix 分支）
# 自动根据当前图形会话选择 x11 或 wayland 后端。
set -e

ROOT="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
BIN="$ROOT/result/bin/grub-designer"

if [[ ! -x "$BIN" ]]; then
  echo "未找到构建产物，请先构建：" >&2
  echo "  cd $ROOT" >&2
  echo "  NIXPKGS_ALLOW_UNFREE=1 nix build .#grub-designer --impure" >&2
  exit 1
fi

export XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"

# 推断当前 DISPLAY 对应的 X11 socket
x_socket=""
if [[ -n "${DISPLAY:-}" ]]; then
  dnum="${DISPLAY##*:}"
  dnum="${dnum%%.*}"
  x_socket="/tmp/.X11-unix/X${dnum}"
fi

# 纯 Wayland 会话（无可用 X11 socket）时，显式用 wayland 后端，
# 避免启动器强制 x11 导致窗口无法映射。
if [[ -n "${WAYLAND_DISPLAY:-}" && ( -z "$x_socket" || ! -S "$x_socket" ) ]]; then
  echo "使用 Wayland 后端启动 Grub Designer..."
  exec env -u DISPLAY "$BIN" \
    --ozone-platform=wayland \
    --user-data-dir="$ROOT/.grub-userdata" "$@"
fi

echo "使用默认（X11）后端启动 Grub Designer..."
exec "$BIN" "$@"
