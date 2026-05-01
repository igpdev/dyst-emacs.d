;;; editing__multiple-cursors.el --- Multiple cursors editing -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for multiple-cursors, allowing simultaneous editing
;; in several places using multiple cursors.

;;; Code:

(use-package multiple-cursors
  :ensure t
  :bind (("C->"     . mc/mark-next-like-this)
         ("C-<"     . mc/mark-previous-like-this)
         ("C-c C-<" . mc/mark-all-like-this)))

(provide 'editing__multiple-cursors)
;;; editing__multiple-cursors.el ends here
