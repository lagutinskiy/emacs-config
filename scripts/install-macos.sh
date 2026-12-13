#!/usr/bin/env bash
# Install Emacs config prerequisites on macOS via Homebrew.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=lib.sh
source "${SCRIPT_DIR}/lib.sh"

if [[ "$(uname -s)" != "Darwin" ]]; then
  die "This script is for macOS. Use scripts/install-opensuse.sh on openSUSE."
fi

if ! command -v brew >/dev/null 2>&1; then
  die "Homebrew not found. Install from https://brew.sh then re-run."
fi

info "Installing Homebrew packages"
# emacs-plus@30: modern GUI Emacs. Falls back to formula emacs if tap unavailable.
brew update

if ! brew tap | grep -qx 'd12frosted/emacs-plus'; then
  info "Tapping d12frosted/emacs-plus"
  brew tap d12frosted/emacs-plus
fi

if brew list --formula emacs-plus@30 >/dev/null 2>&1; then
  info "emacs-plus@30 already installed"
elif brew install emacs-plus@30 --with-native-comp; then
  info "emacs-plus@30 installed"
elif brew list --formula emacs-plus@29 >/dev/null 2>&1; then
  info "emacs-plus@29 already installed"
elif brew install emacs-plus@29 --with-native-comp; then
  info "emacs-plus@29 installed"
else
  warn "emacs-plus install failed — falling back to brew emacs"
  brew install emacs
fi

brew install \
  git \
  curl \
  cmake \
  libtool \
  libvterm \
  fd \
  ripgrep \
  pandoc

info "Installing Nerd Fonts via Homebrew casks"
brew install --cask font-jetbrains-mono-nerd-font || {
  warn "cask font-jetbrains-mono-nerd-font failed — manual download"
  install_nerd_fonts_manual
}

# Symbols font used by nerd-icons (may already be covered by JetBrainsMono NF).
brew install --cask font-symbols-only-nerd-font 2>/dev/null || true

# Ensure Emacs GUI is linked when using emacs-plus.
if [[ -d /opt/homebrew/opt/emacs-plus@30 ]]; then
  brew link --overwrite emacs-plus@30 2>/dev/null || true
elif [[ -d /usr/local/opt/emacs-plus@30 ]]; then
  brew link --overwrite emacs-plus@30 2>/dev/null || true
elif [[ -d /opt/homebrew/opt/emacs-plus@29 ]]; then
  brew link --overwrite emacs-plus@29 2>/dev/null || true
fi

link_emacs_dir
print_next_steps

cat <<EOF

macOS tip: open the Emacs.app from emacs-plus, e.g.:
  open -a Emacs
or ensure \`emacs\` on PATH launches the Homebrew build (\`which emacs\`).
EOF
