;;; ui__rainbow.el --- Display color names as their actual color -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for rainbow-mode, which displays color swatches next
;; to color values (hex, rgb, named colors) in programming buffers.
;; This provides visual feedback so you can see the actual color
;; instead of just reading its name or hex code.  Enabled globally
;; via prog-mode-hook.

;;; Code:

(use-package rainbow-mode
  :ensure t
  :hook (prog-mode . rainbow-mode))

(provide 'ui__rainbow)
;;; ui__rainbow.el ends here
