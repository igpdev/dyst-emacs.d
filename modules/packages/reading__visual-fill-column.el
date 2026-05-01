;;; reading__visual-fill-column.el --- Visual Fill Column for reading and writing -*- lexical-binding: t -*-

;;; Commentary:
;; Optional visual wrapping with centered text column.
;; Not enabled automatically.  Enable manually with:
;;   M-x visual-fill-column-mode

;;; Code:

(use-package visual-fill-column
  :ensure t
  :commands (visual-fill-column-mode)
  :config
  ;; Optional defaults (only applied when mode is enabled manually)
  (setq visual-fill-column-width 100)
  (setq visual-fill-column-center-text t))

(provide 'reading__visual-fill-column)
;;; reading__visual-fill-column.el ends here
