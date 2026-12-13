;;; git.el --- Magit and diff indicators -*- lexical-binding: t; -*-

;;; Commentary:
;; Full Magit client plus fringe/margin hunk markers.

;;; Code:

(use-package magit
  :ensure t
  :commands (magit-status magit-blame magit-log-current magit-project-status)
  :custom
  (magit-display-buffer-function #'magit-display-buffer-same-window-except-diff-v1)
  (magit-save-repository-buffers 'dontask)
  (magit-diff-refine-hunk t))

(use-package diff-hl
  :ensure t
  :after magit
  :hook
  ((prog-mode . diff-hl-mode)
   (text-mode . diff-hl-mode)
   (magit-post-refresh . diff-hl-magit-post-refresh)
   (dired-mode . diff-hl-dired-mode))
  :config
  (global-diff-hl-mode 1)
  (diff-hl-flydiff-mode 1))

(provide 'my-git)
;;; git.el ends here

