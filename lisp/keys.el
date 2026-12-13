;;; keys.el --- SPC leader map -*- lexical-binding: t; -*-

;;; Commentary:
;; Doom/Zed-inspired Space leader bindings via general.el.

;;; Code:

(use-package general
  :ensure t
  :after evil
  :config
  (general-evil-setup t)

  (general-create-definer my/leader-keys
    :states '(normal visual motion)
    :keymaps 'override
    :prefix "SPC"
    :global-prefix "C-SPC")

  (general-create-definer my/local-leader-keys
    :states '(normal visual motion)
    :keymaps 'override
    :prefix "SPC m"
    :global-prefix "C-SPC m")

  (my/leader-keys
    "" '(nil :wk "leader")

    "SPC" '(consult-buffer :wk "buffers")
    ":"   '(execute-extended-command :wk "M-x")
    ";"   '(eval-expression :wk "eval")
    "."   '(find-file :wk "find file")
    "/"   '(consult-line :wk "search buffer")

    ;; Files
    "f"   '(:ignore t :wk "file")
    "f f" '(find-file :wk "find file")
    "f F" '(consult-fd :wk "fd")
    "f r" '(consult-recent-file :wk "recent")
    "f s" '(save-buffer :wk "save")
    "f S" '(write-file :wk "save as")
    "f d" '(dired :wk "dired")

    ;; Project
    "p"   '(:ignore t :wk "project")
    "p p" '(project-switch-project :wk "switch project")
    "p f" '(project-find-file :wk "project file")
    "p b" '(project-switch-to-buffer :wk "project buffer")
    "p d" '(project-find-dir :wk "project dir")
    "p e" '(project-eshell :wk "project eshell")
    "p g" '(consult-ripgrep :wk "project ripgrep")

    ;; Search
    "s"   '(:ignore t :wk "search")
    "s s" '(consult-line :wk "line")
    "s g" '(consult-ripgrep :wk "ripgrep")
    "s G" '(consult-git-grep :wk "git grep")
    "s i" '(consult-imenu :wk "imenu")
    "s o" '(consult-outline :wk "outline")

    ;; Buffers
    "b"   '(:ignore t :wk "buffer")
    "b b" '(consult-buffer :wk "switch")
    "b k" '(kill-current-buffer :wk "kill")
    "b n" '(next-buffer :wk "next")
    "b p" '(previous-buffer :wk "previous")
    "b r" '(revert-buffer :wk "revert")
    "b i" '(ibuffer :wk "ibuffer")

    ;; Windows
    "w"   '(:ignore t :wk "window")
    "w w" '(other-window :wk "other")
    "w d" '(delete-window :wk "delete")
    "w D" '(delete-other-windows :wk "delete others")
    "w s" '(split-window-below :wk "split below")
    "w v" '(split-window-right :wk "split right")
    "w h" '(evil-window-left :wk "left")
    "w j" '(evil-window-down :wk "down")
    "w k" '(evil-window-up :wk "up")
    "w l" '(evil-window-right :wk "right")
    "w =" '(balance-windows :wk "balance")

    ;; Git
    "g"   '(:ignore t :wk "git")
    "g g" '(magit-status :wk "status")
    "g b" '(magit-branch :wk "branch")
    "g l" '(magit-log-current :wk "log")
    "g d" '(magit-diff-buffer-file :wk "diff file")
    "g s" '(magit-stage-file :wk "stage file")

    ;; Open / toggles
    "o"   '(:ignore t :wk "open")
    "o t" '(treemacs :wk "treemacs")
    "o T" '(treemacs-select-window :wk "treemacs select")
    "o v" '(vterm :wk "vterm")
    "o V" '(vterm-other-window :wk "vterm other")
    "o p" '(treemacs-add-and-display-current-project-exclusively :wk "treemacs project")

    ;; Agents
    "a"   '(:ignore t :wk "agent")
    "a s" '(agent-shell :wk "picker")
    "a c" '(agent-shell-anthropic-start-claude-code :wk "claude")
    "a x" '(agent-shell-openai-start-codex :wk "codex")
    "a g" '(agent-shell-xai-start-grok :wk "grok")
    "a a" '(agent-shell-antigravity-start-agent :wk "antigravity")

    ;; Help / quit
    "h"   '(:ignore t :wk "help")
    "h f" '(describe-function :wk "function")
    "h v" '(describe-variable :wk "variable")
    "h k" '(describe-key :wk "key")
    "h m" '(describe-mode :wk "mode")

    "q"   '(:ignore t :wk "quit")
    "q q" '(save-buffers-kill-terminal :wk "quit emacs")
    "q r" '(restart-emacs :wk "restart")))

(provide 'my-keys)
;;; keys.el ends here

