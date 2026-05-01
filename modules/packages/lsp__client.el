;;; lsp__client.el --- Core LSP client configuration -*- lexical-binding: t; -*-

;;; Commentary:
;; Global settings for lsp-mode.  Disables LSP formatting (delegated
;; to external tools), sets diagnostics to flycheck, completion to capf,
;; and defines helper functions.  Does NOT activate lsp-mode for any
;; language – that happens in the language-specific server files.

;;; Code:

;; Silence byte-compiler warnings
(defvar lsp-prefer-flymake)
(defvar lsp-diagnostics-provider)
(defvar lsp-completion-provider)
(defvar lsp-enable-formatting)
(defvar lsp-enable-on-type-formatting)
(defvar lsp-enable-indentation)
(defvar lsp-idle-delay)

(defun my/lsp-disable-formatting ()
  "Disable LSP formatting and indentation in current buffer.
Allows external formatters (e.g., black, prettier, ruff) to handle style."
  (setq-local lsp-enable-formatting nil
              lsp-enable-on-type-formatting nil
              lsp-enable-indentation nil))

(use-package lsp-mode
  :ensure t
  :commands lsp                     ; autoload lsp command, but don't enable yet
  :hook (lsp-mode . my/lsp-disable-formatting)
  :config
  (setq lsp-prefer-flymake nil          ; use flycheck, not flymake
        lsp-diagnostics-provider :flycheck
        lsp-completion-provider :capf   ; standard completion-at-point-functions
        lsp-idle-delay 0.4))            ; wait 0.4s after idle before sending requests

(provide 'lsp__client)
;;; lsp__client.el ends here
