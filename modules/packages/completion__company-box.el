;;; completion__company-box.el --- Company UI frontend -*- lexical-binding: t; -*-
;;; Commentary:
;; UI enhancements for company-mode using company-box.

;;; Code:
(use-package frame-local
  :ensure t)

(use-package company-box
  :ensure t
  :after company
  :hook (company-mode . company-box-mode)
  :custom
  (company-box-icons-alist 'company-box-icons-all-the-icons))

;;; completion__company-box.el ends here
