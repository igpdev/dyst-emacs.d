;;; ui__highlight-indentation.el --- Indentation highlighting (disabled) -*- lexical-binding: t; -*-

;;; Commentary:
;; Highlight indentation levels with background colors.
;;
;; Status: Disabled
;;
;; Installation:
;; - Available on MELPA via `use-package` with :ensure t
;;
;; Notes:
;; - Simpler alternative to `highlight-indent-guides`
;; - Highlights full indentation blocks instead of guide characters
;; - Can conflict visually with some themes
;; - Previously configured for `rjsx-mode`

;;; Code:
(use-package highlight-indentation
  :ensure t
  :disabled t
  ;; :hook (rjsx-mode . highlight-indentation-mode)
  ;; :init
  ;; (setq highlight-indentation-blank-lines t)
  ;; :config
  ;; (set-face-background 'highlight-indentation-face "#002147")
  ;; (set-face-background 'highlight-indentation-current-column-face "#423d3d")
  )

(provide 'ui__highlight-indentation)
;;; ui__highlight-indentation.el ends here
