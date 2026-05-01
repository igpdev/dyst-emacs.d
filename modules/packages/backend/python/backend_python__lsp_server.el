;;; backend_python__lsp_server.el --- Python LSP activation (pyright/basedpyright) -*- lexical-binding: t; -*-
;;; Commentary:
;; Activates lsp-mode for .py files using a Python language server.
;; Assumes lsp-mode is already configured (in lsp__client.el).
;; Uses lsp-pyright for pyright integration.
;;
;; Prerequisites (system):
;;   npm install -g pyright
;;
;;; Code:

;; Silence byte-compiler
(defvar lsp-language-id-configuration)

;; Ensure python-mode is loaded
(require 'python)

;; Load lsp-pyright (registers pyright as an LSP server)
(use-package lsp-pyright
  :ensure t
  :after lsp-mode)

;; Add .py to auto-mode-alist
(add-to-list 'auto-mode-alist '("\\.py\\'" . python-mode))

;; Activate LSP when entering python-mode
(defun my/python-lsp-activate ()
  "Start LSP for Python buffers."
  (when (derived-mode-p 'python-mode)
    (lsp-deferred)))
(add-hook 'python-mode-hook #'my/python-lsp-activate)

;; Configure Python-specific LSP settings after lsp-mode loads
(with-eval-after-load 'lsp-mode
  ;; Map python-mode to language id "python"
  (add-to-list 'lsp-language-id-configuration '(python-mode . "python")))
(provide 'backend_python__lsp_server)
;;; backend_python__lsp_server.el ends here
