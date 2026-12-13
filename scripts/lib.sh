#!/usr/bin/env bash
# Shared helpers for install scripts.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

info()  { printf '==> %s\n' "$*"; }
warn()  { printf '!!  %s\n' "$*" >&2; }
die()   { printf 'error: %s\n' "$*" >&2; exit 1; }

# ~/.emacs (and ~/.emacs.el) are loaded instead of ~/.emacs.d/init.el.
# openSUSE still drops a skeleton ~/.emacs in the home directory.
retire_shadowing_init() {
  local base file backup
  for base in .emacs .emacs.el .emacs.elc; do
    file="${HOME}/${base}"
    if [[ -e "${file}" || -L "${file}" ]]; then
      backup="${file}.bak.$(date +%Y%m%d%H%M%S)"
      warn "Moving ${file} aside (it overrides ~/.emacs.d/init.el) -> ${backup}"
      mv "${file}" "${backup}"
    fi
  done
}

link_emacs_dir() {
  retire_shadowing_init
  local target="${HOME}/.emacs.d"
  if [[ -L "${target}" ]]; then
    local current
    current="$(readlink "${target}")"
    if [[ "${current}" == "${REPO_ROOT}" ]]; then
      info "~/.emacs.d already points at this repo"
      return 0
    fi
    warn "Replacing symlink ${target} -> ${current}"
    rm "${target}"
  elif [[ -e "${target}" ]]; then
    local backup="${target}.bak.$(date +%Y%m%d%H%M%S)"
    info "Backing up existing ${target} -> ${backup}"
    mv "${target}" "${backup}"
  fi
  ln -s "${REPO_ROOT}" "${target}"
  info "Linked ${target} -> ${REPO_ROOT}"
}

install_nerd_fonts_manual() {
  # Fallback when distro/cask packages are unavailable.
  local fonts_dir="${HOME}/.local/share/fonts"
  local tmp
  tmp="$(mktemp -d)"
  mkdir -p "${fonts_dir}"

  info "Downloading JetBrainsMono Nerd Font"
  curl -fsSL \
    "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz" \
    -o "${tmp}/JetBrainsMono.tar.xz"
  tar -xJf "${tmp}/JetBrainsMono.tar.xz" -C "${fonts_dir}"

  info "Downloading Symbols Nerd Font"
  curl -fsSL \
    "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/NerdFontsSymbolsOnly.tar.xz" \
    -o "${tmp}/Symbols.tar.xz"
  tar -xJf "${tmp}/Symbols.tar.xz" -C "${fonts_dir}"

  if command -v fc-cache >/dev/null 2>&1; then
    fc-cache -f "${fonts_dir}" || true
  fi
  rm -rf "${tmp}"
  info "Nerd Fonts installed under ${fonts_dir}"
}

print_next_steps() {
  cat <<EOF

Done.

Next:
  1. Start GUI Emacs once so Elpaca can install packages:
       emacs
  2. Optional language servers: gopls, rust-analyzer, basedpyright, bash-language-server
  3. Optional agents (Claude/Codex/Grok/Antigravity): see README.md

Leader key is SPC. Font face defaults to JetBrainsMono Nerd Font.
EOF
}
