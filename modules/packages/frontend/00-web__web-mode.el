;;; 00-web__web-mode.el --- ERB/Web Mode configuration for Ruby on Rails -*- lexical-binding: t; -*-

;;; Commentary:
;; Configures web-mode for ERB templates in Ruby on Rails projects.
;; Sets indentation, enables Ruby syntax highlighting, and configures LSP.

;;; Code:

(declare-function web-mode-set-engine "web-mode" (&optional engine))

(use-package web-mode
  :ensure t
  :mode (("\\.erb\\'" . web-mode)
         ("\\.html\\.erb\\'" . web-mode))
  :config
  (setq web-mode-enable-engine-detection t
        web-mode-engines-alist '(("erb" . "\\.erb\\'"))
        web-mode-markup-indent-offset 2
        web-mode-code-indent-offset 2
        web-mode-css-indent-offset 2

        ;; Enable Ruby syntax highlighting in ERB blocks
        web-mode-enable-block-face t
        web-mode-enable-part-face t
        web-mode-enable-comment-interpolation t
        web-mode-enable-heredoc-fontification t)

  ;; ERB → ruby-lsp only (DO NOT call lsp manually)
  (add-hook 'web-mode-hook
            (lambda ()
              (when (and buffer-file-name
                         (string-match-p "\\.erb\\'" buffer-file-name))
                (setq-local lsp-enabled-clients '(ruby-lsp))
                ;; Force web-mode to recognize ERB engine
                (web-mode-set-engine "erb")))))

(provide '00-web__web-mode)
;;; 00-web__web-mode.el ends here
