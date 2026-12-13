;;; ui.el --- Theme, fonts, modeline, chrome -*- lexical-binding: t; -*-

;;; Commentary:
;; Atom One Dark, Nerd Fonts, doom-modeline, minimal chrome.

;;; Code:

(use-package emacs
  :ensure nil
  :config
  (setq inhibit-startup-screen t
        initial-scratch-message nil
        ring-bell-function #'ignore
        use-dialog-box nil
        use-file-dialog nil
        frame-title-format '("%b — Emacs")
        visible-bell nil)
  (setq-default cursor-type 'box
                indent-tabs-mode nil
                tab-width 4
                fill-column 100)
  (global-display-line-numbers-mode 1)
  (column-number-mode 1)
  (show-paren-mode 1)
  (electric-pair-mode 1)
  (pixel-scroll-precision-mode 1)
  ;; Relative line numbers in programming buffers (vim-friendly).
  (setq display-line-numbers-type 'relative)
  (dolist (mode '(org-mode-hook
                  term-mode-hook
                  vterm-mode-hook
                  eshell-mode-hook
                  treemacs-mode-hook
                  magit-status-mode-hook))
    (add-hook mode (lambda () (display-line-numbers-mode -1)))))

(defun my/set-fonts ()
  "Prefer JetBrainsMono Nerd Font; fall back to monospace."
  (let* ((candidates '("JetBrainsMono Nerd Font"
                       "JetBrainsMono NF"
                       "Symbols Nerd Font Mono"
                       "monospace"))
         (family (seq-find (lambda (f)
                             (member f (font-family-list)))
                           candidates)))
    (when family
      (set-face-attribute 'default nil :family family :height 120)
      (set-face-attribute 'fixed-pitch nil :family family)
      (set-face-attribute 'variable-pitch nil :family family))))

(add-hook 'after-init-hook #'my/set-fonts)
(add-hook 'server-after-make-frame-hook #'my/set-fonts)

(use-package atom-one-dark-theme
  :ensure t
  :config
  (load-theme 'atom-one-dark t))

(use-package nerd-icons
  :ensure t
  :custom
  (nerd-icons-font-family "Symbols Nerd Font Mono"))

(use-package doom-modeline
  :ensure t
  :after nerd-icons
  :init
  (setq doom-modeline-height 28
        doom-modeline-bar-width 4
        doom-modeline-icon t
        doom-modeline-major-mode-icon t
        doom-modeline-buffer-file-name-style 'truncate-upto-project
        doom-modeline-project-detection 'project)
  :config
  (doom-modeline-mode 1))

(use-package which-key
  :ensure t
  :init
  (setq which-key-idle-delay 0.4)
  :config
  (which-key-mode 1))

(use-package restart-emacs
  :ensure t
  :commands restart-emacs)

(provide 'my-ui)
;;; ui.el ends here

