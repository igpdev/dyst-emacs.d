;;; ui__highlight-indent-guides.el --- Indent guides visualization (disabled) -*- lexical-binding: t; -*-

;;; Commentary:
;; Display indentation guides in buffers for better visual structure.
;;
;; Status: Disabled
;;
;; Installation:
;; - Available on MELPA via `use-package` with :ensure t
;;
;; Notes:
;; - Useful for deeply nested code (e.g., JS/TS, Python)
;; - Can be visually noisy depending on theme
;; - Previously configured for `rjsx-mode`

;;; Code:
(use-package highlight-indent-guides
  :ensure t
  :disabled t
  ;; :hook (rjsx-mode . highlight-indent-guides-mode)
  ;; :init
  ;; (setq highlight-indent-guides-method 'character)
  ;; :config
  ;; (set-face-background 'highlight-indent-guides-character-face "#002147")
  ;; (set-face-background 'highlight-indent-guides-top-character-face "#423d3d")
  ;; (setq highlight-indent-guides-auto-enabled t)
  ;; (setq highlight-indent-guides-responsive 'top)
  )

(provide 'ui__highlight-indent-guides)
;;; ui__highlight-indent-guides.el ends here
