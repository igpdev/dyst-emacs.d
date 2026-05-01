;;; lsp__ui.el --- Visual overlays and documentation for LSP -*- lexical-binding: t; -*-

;;; Commentary:
;; Adds lsp-ui for inline documentation, sideline diagnostics, etc.
;; Configured with a short doc delay and sideline disabled (to reduce
;; clutter).  Loads after lsp-mode.

;;; Code:

(use-package lsp-ui
  :ensure t
  :after lsp-mode                   ; lsp__client already provides lsp-mode
  :hook (lsp-mode . lsp-ui-mode)    ; enable lsp-ui whenever lsp-mode starts
  :config
  (setq lsp-ui-doc-delay 0.5
        lsp-ui-sideline-enable nil  ; you can re‑enable this if you like
        lsp-ui-doc-position 'at-point))

(provide 'lsp__ui)
;;; lsp__ui.el ends here
