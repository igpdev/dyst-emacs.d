;;; editing__markdown.el --- Markdown mode configuration  -*- lexical-binding: t; -*-

;;; Commentary:

;; Configuration for markdown-mode and gfm-mode packages, providing
;; Markdown editing, rendering, and preview functionality.

;;; Code:

(require 'markdown-mode)

(use-package markdown-mode
  :ensure t
  :mode (("README\\.md\\'" . gfm-mode)
         ("\\.md\\'" . markdown-mode))
  :init
  ;; Use MultiMarkdown for rendering
  (setq markdown-command "multimarkdown")

  ;; Prefer horizontal (below) split for preview window
  (setq split-height-threshold 0)
  (setq split-width-threshold nil)

  :bind (:map markdown-mode-map
              ("C-c C-e" . markdown-do)))

;; Optional: make sure live preview is never enabled automatically
(add-hook 'markdown-mode-hook
          (lambda ()
            (when (bound-and-true-p markdown-live-preview-mode)
              (markdown-live-preview-mode -1))))

(provide 'editing__markdown)
;;; editing__markdown.el ends here
