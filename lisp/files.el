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
  (treemacs-position 'right)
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
    (treemacs-hide-gitignored-files-mode 1))
  ;; An empty workspace prompts for "Project root" in the minibuffer.
  ;; Vertico then draws that directory listing under the windows, while
  ;; the side window stays blank until the prompt returns.
  (advice-add #'treemacs--read-first-project-path :override
              #'my/treemacs-read-first-project-path))

(defun my/treemacs-read-first-project-path ()
  "Choose a Treemacs root without prompting.
Prefer the project of the window Treemacs was opened from, then that
window's `default-directory'."
  (when (treemacs-workspace->is-empty?)
    (let* ((origin (or (get-mru-window nil nil t)
                       (next-window nil 'no-minibuf)))
           (buffer (and origin (window-buffer origin))))
      (file-truename
       (or (and buffer
                (with-current-buffer buffer
                  (when-let ((project (project-current nil)))
                    (project-root project))))
           (and buffer (buffer-local-value 'default-directory buffer))
           default-directory)))))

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

