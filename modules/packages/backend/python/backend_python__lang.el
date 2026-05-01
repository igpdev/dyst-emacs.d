;;; backend_python__lang.el --- Python editing support (indentation, formatting) -*- lexical-binding: t; -*-

;;; Commentary:
;; Provides syntax highlighting, indentation, and automatic formatting
;; with black and isort for .py files.  Does NOT include LSP – that is
;; handled by backend_python__lsp_server.el.
;;
;; Prerequisites (per project virtualenv):
;;   python3 -m venv .venv
;;   source .venv/bin/activate
;;   pip install black isort
;;
;; pyvenv-tracking-mode (backend__pyvenv.el) activates the env
;; automatically, so black/isort are resolved from the correct env.
;;
;;; Code:

(require 'python)

;; Emacs 30.1+: prefer tree-sitter mode for better highlighting/indentation
(add-to-list 'auto-mode-alist '("\\.py\\'" . python-ts-mode))

;; Python-specific editing settings
(defun my/python-mode-hook ()
  "Configure Python modes for PEP8."
  (setq-local indent-tabs-mode nil
              python-indent-offset 4
              python-indent-guess-indent-offset nil))

(add-hook 'python-ts-mode-hook #'my/python-mode-hook)
(add-hook 'python-mode-hook    #'my/python-mode-hook) ; fallback

;; ----------------------------------------------------------------------
;; Automatic formatting with black and isort before saving
;; ----------------------------------------------------------------------
(defun my/python-format-before-save ()
  "Format Python buffer with black and isort before saving."
  (when (derived-mode-p 'python-ts-mode 'python-mode)
    (let ((file (buffer-file-name)))
      (when file
        (call-process "black"  nil nil nil "--quiet" file)
        (call-process "isort"  nil nil nil "--profile" "black" file)
        ;; Revert buffer silently so Emacs reflects what black/isort wrote
        (revert-buffer nil t t)))))

(add-hook 'before-save-hook #'my/python-format-before-save)

(provide 'backend_python__lang)
;;; backend_python__lang.el ends here
