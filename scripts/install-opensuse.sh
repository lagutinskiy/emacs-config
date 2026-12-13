#!/usr/bin/env bash
# Install Emacs config prerequisites on openSUSE (Tumbleweed / Leap).
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=lib.sh
source "${SCRIPT_DIR}/lib.sh"

if [[ ! -f /etc/os-release ]] || ! grep -qiE 'opensuse|suse' /etc/os-release; then
  die "This script is for openSUSE (detected something else). Use scripts/install-macos.sh on macOS."
fi

if ! command -v zypper >/dev/null 2>&1; then
  die "zypper not found"
fi

info "Refreshing repos and installing packages"
# emacs-x11: GUI binary. emacs-vterm: system module (Elpaca may still build its own).
# Prefer pgtk when available (Wayland); fall back to X11 package set.
PKGS=(
  emacs
  emacs-el
  emacs-x11
  git
  curl
  cmake
  gcc
  gcc-c++
  make
  libtool
  pkgconf
  fd
  ripgrep
  pandoc
)

# Optional — ignore if missing on this release.
OPTIONAL_PKGS=(
  emacs-vterm
  libvterm0
  libvterm-devel
)

sudo zypper --non-interactive refresh
sudo zypper --non-interactive install -y "${PKGS[@]}"

for pkg in "${OPTIONAL_PKGS[@]}"; do
  info "Installing optional package: ${pkg}"
  sudo zypper --non-interactive install -y "${pkg}" || warn "Skipped ${pkg}"
done

info "Installing Nerd Fonts"
if command -v flatpak >/dev/null 2>&1 && flatpak search org.nerdfonts 2>/dev/null | grep -qi nerd; then
  warn "Flatpak Nerd Fonts available but using manual install for JetBrainsMono"
fi
install_nerd_fonts_manual

link_emacs_dir
print_next_steps
