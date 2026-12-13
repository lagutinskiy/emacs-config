;;; early-init.el --- Early startup tweaks -*- lexical-binding: t; -*-

;;; Commentary:
;; Runs before package/UI init. Keep chrome off and startup fast.

;;; Code:

;; Prefer Elpaca over package.el.
(setq package-enable-at-startup nil)

;; No menu, toolbar, or scroll bars (Zed-like chrome).
(setq-default
 menu-bar-mode nil
 tool-bar-mode nil
 scroll-bar-mode nil)
(when (fboundp 'menu-bar-mode) (menu-bar-mode -1))
(when (fboundp 'tool-bar-mode) (tool-bar-mode -1))
(when (fboundp 'scroll-bar-mode) (scroll-bar-mode -1))
(when (fboundp 'horizontal-scroll-bar-mode) (horizontal-scroll-bar-mode -1))

;; Faster startup: raise GC threshold during init.
(setq gc-cons-threshold (* 128 1024 1024)
      gc-cons-percentage 0.6
      read-process-output-max (* 4 1024 1024)
      frame-inhibit-implied-resize t
      inhibit-startup-screen t
      inhibit-startup-message t
      inhibit-compacting-font-caches t)

;; Native-comp quiet when available (Emacs 28+).
(when (boundp 'native-comp-async-report-warnings-errors)
  (setq native-comp-async-report-warnings-errors 'silent))

(provide 'early-init)
;;; early-init.el ends here
