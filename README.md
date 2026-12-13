# Emacs config (Zed replacement)

Vanilla modular Emacs 29+ setup: Atom One Dark, Evil (vim keys), Magit, vterm,
Treemacs, Vertico/Consult fuzzy find, Org, Eglot + tree-sitter languages, and
ACP agents via [agent-shell](https://github.com/xenodium/agent-shell).

## Quick start

### Install scripts

From this repo:

```bash
# openSUSE (Tumbleweed / Leap)
./scripts/install-opensuse.sh

# macOS (Homebrew)
./scripts/install-macos.sh
```

These install Emacs (GUI), vterm build deps, `fd` / `ripgrep` / `pandoc`, JetBrainsMono
Nerd Font, and symlink this repo to `~/.emacs.d` (existing configs are backed up).

### Manual symlink

```bash
# ~/.emacs is loaded instead of ~/.emacs.d/init.el (openSUSE ships a skeleton).
mv ~/.emacs ~/.emacs.bak 2>/dev/null || true
mv ~/.emacs.d ~/.emacs.d.bak 2>/dev/null || true
ln -s /path/to/emacs-config ~/.emacs.d
emacs
```

First launch takes a few minutes while Elpaca installs packages (`vterm` compiles
against `libvterm`).

## Prerequisites

### Emacs

Emacs **29+** with GUI support (for fonts and Treemacs icons).

Examples:

```bash
# openSUSE
sudo zypper install emacs emacs-nox  # or emacs-pgtk if available

# Fedora
sudo dnf install emacs

# Debian/Ubuntu
sudo apt install emacs
```

### Nerd Font

Install **JetBrainsMono Nerd Font** (or edit `lisp/ui.el` → `my/set-fonts`):

- https://www.nerdfonts.com/font-downloads

Also install **Symbols Nerd Font Mono** for `nerd-icons` glyphs.

### vterm build deps

```bash
# openSUSE
sudo zypper install libvterm-devel cmake gcc make libtool

# Fedora
sudo dnf install libvterm-devel cmake gcc make libtool

# Debian/Ubuntu
sudo apt install libvterm-dev cmake gcc make libtool-bin
```

### Optional CLI helpers

| Tool | Used by |
|------|---------|
| `fd` | `consult-fd` / `SPC f F` |
| `ripgrep` (`rg`) | `consult-ripgrep` / `SPC s g` |
| `pandoc` | Markdown preview |

### Language servers (optional)

| Language | Server |
|----------|--------|
| Go | `gopls` |
| Rust | `rust-analyzer` |
| Python | `basedpyright` (or `pyright`) |
| Bash | `bash-language-server` |

Tree-sitter grammars: `M-x treesit-install-language-grammar` for `go`, `rust`,
`python`, `bash`, `yaml`, `json`, `dockerfile`, `markdown` as needed. Without a
grammar, classic major modes (`go-mode`, `rust-mode`, …) still load.

### AI agents (optional)

Install each CLI and sign in once outside Emacs:

```bash
# Claude Agent + ACP bridge
# (install Claude Code per Anthropic docs, then:)
npm install -g @agentclientprotocol/claude-agent-acp

# OpenAI Codex + ACP bridge
npm install -g @agentclientprotocol/codex-acp

# Grok Build (xAI)
curl -fsSL https://x.ai/cli/unified/install.sh | bash
# then: grok   # browser login once

# Google Antigravity
curl -fsSL https://antigravity.google/cli/install.sh | bash
# then: agy    # or: agy acp --login
```

Ensure `claude-agent-acp`, `codex-acp`, `grok`, and `agy` are on `PATH` inside
Emacs (`M-x getenv RET PATH`).

## Layout

```
early-init.el   # chrome off, GC, disable package.el
init.el         # Elpaca + module loader
lisp/
  ui.el         # theme, fonts, doom-modeline
  evil.el       # vim keys
  completion.el # vertico / consult / orderless
  files.el      # project.el + treemacs
  terminal.el   # vterm
  git.el        # magit + diff-hl
  langs.el      # treesit, eglot, csv/yaml/json/...
  org.el        # org + org-modern
  agents.el     # agent-shell ACP
  keys.el       # SPC leader map
```

## Leader keys (`SPC`)

| Keys | Action |
|------|--------|
| `SPC SPC` | Switch buffer |
| `SPC .` / `SPC f f` | Find file |
| `SPC f F` | `fd` find |
| `SPC p p` | Switch project |
| `SPC p f` | Project file |
| `SPC s g` | Ripgrep |
| `SPC g g` | Magit status |
| `SPC o t` | Treemacs |
| `SPC o v` | vterm |
| `SPC a s` | Agent picker |
| `SPC a c` | Claude |
| `SPC a x` | Codex |
| `SPC a g` | Grok |
| `SPC a a` | Antigravity |
| `SPC q q` | Quit |
| `SPC q r` | Restart Emacs |

Which-key pops up after a short delay on incomplete chords.

## Supported languages / formats

Go, Rust, Python, Markdown, Bash/shell, YAML, JSON, CSV, Dockerfile — plus Org.

## Notes

- No menu bar, tool bar, or scroll bars.
- Status line: `doom-modeline` at the bottom.
- Auth for agents stays in each vendor CLI; this repo never stores API keys.
- After pulling config changes: `SPC q r` or restart Emacs so Elpaca can update.
