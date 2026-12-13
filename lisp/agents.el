;;; agents.el --- AI coding agents via ACP -*- lexical-binding: t; -*-

;;; Commentary:
;; agent-shell integrations for Claude, Codex, Grok Build, and Antigravity.
;; Authenticate each CLI outside Emacs once; no secrets live in this config.

;;; Code:

(use-package agent-shell
  :ensure t
  :commands (agent-shell
             agent-shell-anthropic-start-claude-code
             agent-shell-openai-start-codex
             agent-shell-xai-start-grok
             agent-shell-antigravity-start-agent)
  :config
  (require 'agent-shell-anthropic)
  (require 'agent-shell-openai)
  (require 'agent-shell-xai)
  (require 'agent-shell-antigravity)
  ;; Prefer CLI login / cached credentials for each provider.
  (setq agent-shell-anthropic-authentication
        (agent-shell-anthropic-make-authentication :login t)
        agent-shell-openai-authentication
        (agent-shell-openai-make-authentication :login t)
        agent-shell-antigravity-authentication
        (agent-shell-antigravity-make-authentication :login t)))

(provide 'my-agents)
;;; agents.el ends here
