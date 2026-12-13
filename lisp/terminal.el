;;; terminal.el --- Terminal emulator -*- lexical-binding: t; -*-

;;; Commentary:
;; vterm for a fast in-Emacs terminal.

;;; Code:

(use-package vterm
  :ensure t
  :commands (vterm vterm-other-window)
  :custom
  (vterm-max-scrollback 10000)
  (vterm-kill-buffer-on-exit t)
  (vterm-buffer-name-string "vterm %s")
  :config
  ;; Keep Evil from capturing keys needed by the shell when desired.
  (when (boundp 'evil-insert-state-modes)
    (add-to-list 'evil-insert-state-modes 'vterm-mode)))

(provide 'my-terminal)
;;; terminal.el ends here

