;;; langs.el --- Language and file-format support -*- lexical-binding: t; -*-

;;; Commentary:
;; Tree-sitter modes (when grammars exist), Eglot LSP, and CSV/YAML/JSON/
;; Dockerfile/Markdown helpers.

;;; Code:

(defun my/treesit-ready-p (language)
  "Return non-nil if tree-sitter LANGUAGE grammar is available."
  (and (fboundp 'treesit-ready-p)
       (treesit-ready-p language t)))

(use-package treesit
  :ensure nil
  :custom
  (treesit-font-lock-level 4)
  :config
  (setq treesit-language-source-alist
        '((bash "https://github.com/tree-sitter/tree-sitter-bash")
          (css "https://github.com/tree-sitter/tree-sitter-css")
          (dockerfile "https://github.com/camdencheek/tree-sitter-dockerfile")
          (go "https://github.com/tree-sitter/tree-sitter-go")
          (gomod "https://github.com/camdencheek/tree-sitter-go-mod")
          (json "https://github.com/tree-sitter/tree-sitter-json")
          (markdown "https://github.com/ikatyang/tree-sitter-markdown")
          (python "https://github.com/tree-sitter/tree-sitter-python")
          (rust "https://github.com/tree-sitter/tree-sitter-rust")
          (toml "https://github.com/tree-sitter/tree-sitter-toml")
          (yaml "https://github.com/ikatyang/tree-sitter-yaml")))
  ;; Remap classic modes → treesit only when the grammar is present.
  (dolist (pair '((go-mode . go-ts-mode)
                  (rust-mode . rust-ts-mode)
                  (python-mode . python-ts-mode)
                  (sh-mode . bash-ts-mode)
                  (js-json-mode . json-ts-mode)
                  (json-mode . json-ts-mode)
                  (yaml-mode . yaml-ts-mode)
                  (dockerfile-mode . dockerfile-ts-mode)))
    (let* ((from (car pair))
           (to (cdr pair))
           (lang (pcase to
                   ('go-ts-mode 'go)
                   ('rust-ts-mode 'rust)
                   ('python-ts-mode 'python)
                   ('bash-ts-mode 'bash)
                   ('json-ts-mode 'json)
                   ('yaml-ts-mode 'yaml)
                   ('dockerfile-ts-mode 'dockerfile)
                   (_ nil))))
      (when (and lang (my/treesit-ready-p lang) (fboundp to))
        (add-to-list 'major-mode-remap-alist (cons from to))))))

(use-package eglot
  :ensure nil
  :commands (eglot eglot-ensure)
  :custom
  (eglot-autoshutdown t)
  (eglot-extend-to-xref t)
  (eglot-events-buffer-size 0)
  :hook
  ((go-ts-mode . eglot-ensure)
   (go-mode . eglot-ensure)
   (rust-ts-mode . eglot-ensure)
   (rust-mode . eglot-ensure)
   (python-ts-mode . eglot-ensure)
   (python-mode . eglot-ensure)
   (bash-ts-mode . eglot-ensure)
   (sh-mode . eglot-ensure))
  :config
  (add-to-list 'eglot-server-programs
               '((python-mode python-ts-mode)
                 . ("basedpyright-langserver" "--stdio")))
  (add-to-list 'eglot-server-programs
               '((bash-mode bash-ts-mode sh-mode)
                 . ("bash-language-server" "start"))))

(use-package markdown-mode
  :ensure t
  :mode (("\\.md\\'" . markdown-mode)
         ("\\.markdown\\'" . markdown-mode)
         ("README\\.md\\'" . gfm-mode))
  :custom
  (markdown-fontify-code-blocks-natively t))

(use-package csv-mode
  :ensure t
  :mode ("\\.csv\\'" . csv-mode)
  :custom
  (csv-separators '("," ";" "\t")))

(use-package yaml-mode
  :ensure t
  :mode ("\\.ya?ml\\'" . yaml-mode))

(use-package json-mode
  :ensure t
  :mode ("\\.json\\'" . json-mode))

(use-package dockerfile-mode
  :ensure t
  :mode (("Dockerfile\\'" . dockerfile-mode)
         ("\\.dockerfile\\'" . dockerfile-mode)))

(use-package go-mode
  :ensure t
  :mode ("\\.go\\'" . go-mode))

(use-package rust-mode
  :ensure t
  :mode ("\\.rs\\'" . rust-mode)
  :custom
  (rust-format-on-save t))

(use-package python
  :ensure nil
  :mode ("\\.py\\'" . python-mode)
  :custom
  (python-indent-offset 4)
  (python-shell-interpreter "python3"))

(use-package sh-script
  :ensure nil
  :mode (("\\.sh\\'" . sh-mode)
         ("\\.bash\\'" . sh-mode)
         ("\\.zsh\\'" . sh-mode)))

(provide 'my-langs)
;;; langs.el ends here
