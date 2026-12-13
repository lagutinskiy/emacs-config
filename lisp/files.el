;;; files.el --- Project tree and file navigation -*- lexical-binding: t; -*-

;;; Commentary:
;; project.el + Treemacs for a Zed-like file tree.

;;; Code:

(use-package project
  :ensure nil
  :custom
  (project-switch-commands
   '((project-find-file "Find file")
     (project-find-regexp "Find regexp")
     (project-find-dir "Find directory")
     (project-dired "Dired")
     (project-eshell "Eshell")
     (magit-project-status "Magit")
     (vterm "Vterm"))))

(use-package treemacs
  :ensure t
  :defer t
  :custom
  (treemacs-width 32)
  (treemacs-follow-after-init t)
  (treemacs-is-never-other-window t)
  (treemacs-project-follow-cleanup t)
  (treemacs-sorting 'alphabetic-case-insensitive-asc)
  (treemacs-persist-file (expand-file-name "treemacs-persist" user-emacs-directory))
  :config
  (treemacs-follow-mode 1)
  (treemacs-filewatch-mode 1)
  (treemacs-fringe-indicator-mode 'always)
  (when (fboundp 'treemacs-git-mode)
    (treemacs-git-mode 'deferred))
  (when (fboundp 'treemacs-hide-gitignored-files-mode)
    (treemacs-hide-gitignored-files-mode 1)))

(use-package treemacs-evil
  :ensure t
  :after (treemacs evil))

(use-package treemacs-magit
  :ensure t
  :after (treemacs magit))

(use-package treemacs-nerd-icons
  :ensure t
  :after (treemacs nerd-icons)
  :config
  (treemacs-load-theme "nerd-icons"))

(use-package dired
  :ensure nil
  :commands (dired dired-jump)
  :custom
  (dired-listing-switches "-alh --group-directories-first")
  (dired-dwim-target t)
  (dired-kill-when-opening-new-dired-buffer t))

(use-package dired-x
  :ensure nil
  :after dired)

(provide 'my-files)
;;; files.el ends here

