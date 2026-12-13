;;; completion.el --- Vertico / Consult / Orderless -*- lexical-binding: t; -*-

;;; Commentary:
;; Fuzzy minibuffer completion and search, Zed-like find UX.

;;; Code:

(use-package vertico
  :ensure t
  :init
  (vertico-mode 1)
  :custom
  (vertico-cycle t)
  (vertico-resize nil)
  (vertico-count 15))

(use-package orderless
  :ensure t
  :custom
  (completion-styles '(orderless basic))
  (completion-category-defaults nil)
  (completion-category-overrides
   '((file (styles partial-completion)))))

(use-package marginalia
  :ensure t
  :init
  (marginalia-mode 1))

(use-package consult
  :ensure t
  :bind
  (("C-s" . consult-line)
   ("C-x b" . consult-buffer)
   ("C-x C-r" . consult-recent-file)
   ("M-y" . consult-yank-pop)
   ("M-g i" . consult-imenu)
   ("M-g g" . consult-goto-line)
   ("M-s r" . consult-ripgrep)
   ("M-s f" . consult-fd))
  :custom
  (consult-narrow-key "<")
  (consult-preview-key 'any)
  :init
  (setq register-preview-delay 0.25
        register-preview-function #'consult-register-format)
  (advice-add #'register-preview :override #'consult-register-window)
  (setq xref-show-xrefs-function #'consult-xref
        xref-show-definitions-function #'consult-xref)
  :config
  (consult-customize
   consult-theme consult-ripgrep consult-git-grep consult-grep
   consult-bookmark consult-recent-file consult-xref
   :preview-key '(:debounce 0.2 any)))

(use-package embark
  :ensure t
  :bind
  (("C-." . embark-act)
   ("C-;" . embark-dwim)
   ("C-h B" . embark-bindings))
  :custom
  (embark-indicators
   '(embark-minimal-indicator
     embark-highlight-indicator
     embark-isearch-highlight-indicator)))

(use-package embark-consult
  :ensure t
  :after (embark consult)
  :hook (embark-collect-mode . consult-preview-at-point-mode))

(use-package emacs
  :ensure nil
  :custom
  (enable-recursive-minibuffers t)
  (tab-always-indent 'complete)
  (read-extended-command-predicate #'command-completion-default-include-p)
  :init
  (setq completion-cycle-threshold 3
        minibuffer-prompt-properties
        '(read-only t cursor-intangible t face minibuffer-prompt))
  (add-hook 'minibuffer-setup-hook #'cursor-intangible-mode))

(use-package recentf
  :ensure nil
  :init
  (setq recentf-max-saved-items 200
        recentf-max-menu-items 25)
  :config
  (recentf-mode 1))

(use-package savehist
  :ensure nil
  :config
  (savehist-mode 1))

(provide 'my-completion)
;;; completion.el ends here

