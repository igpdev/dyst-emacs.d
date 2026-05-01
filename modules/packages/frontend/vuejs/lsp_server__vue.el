;;; lsp_server__vue.el --- Vue.js LSP with Volar -*- lexical-binding: t; -*-

;;; Commentary:
;; Activates lsp-mode for .vue files using the Volar language server.
;; Requires `@vue/language-server` installed globally (or in project).
;; All web-mode‑dependent setup is deferred until web-mode actually loads.

;;; Code:

;; Silence byte‑compiler: declare variables and functions from other packages
(defvar lsp-language-id-configuration)
(declare-function lsp "lsp-mode" ())

;; Define the LSP activation function (it's safe to define now)
(defun my/vue-lsp-activate ()
  "Start LSP for Vue files, but only if the buffer is in web-mode."
  (when (derived-mode-p 'web-mode)
    (lsp)))                         ; calls `lsp` from lsp‑mode (autoloaded)

;; Defer everything that depends on web‑mode until it's loaded
(with-eval-after-load 'web-mode
  ;; Associate .vue files with web‑mode
  (add-to-list 'auto-mode-alist '("\\.vue\\'" . web-mode))

  ;; Activate LSP when web-mode starts on a Vue file
  (add-hook 'web-mode-hook #'my/vue-lsp-activate))

;; Configure LSP specifics only after lsp‑mode is loaded
(with-eval-after-load 'lsp-mode
  ;; Map web‑mode buffers to language ID "vue" for Volar
  (add-to-list 'lsp-language-id-configuration '(web-mode . "vue"))
  ;; Uncomment if you need to set a custom server command:
  ;; (setq lsp-clients-vue-language-server-command '("vue-language-server" "--stdio"))
  )

(provide 'lsp_server__vue)
;;; lsp_server__vue.el ends here
