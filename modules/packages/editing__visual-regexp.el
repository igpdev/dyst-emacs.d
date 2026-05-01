;;; editing__visual-regexp.el --- Visual regexp replace and mark -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for visual-regexp, providing interactive regexp-based
;; replace and query-replace with visual feedback, plus integration
;; with multiple-cursors for marking matches.

;;; Code:

(use-package visual-regexp
  :ensure t
  :bind (("C-c r" . vr/replace)
         ("C-c q" . vr/query-replace)
         ("C-c m" . vr/mc-mark)))

(provide 'editing__visual-regexp)
;;; editing__visual-regexp.el ends here
