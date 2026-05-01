;;; org__org-bullets.el --- Org bullets visual enhancement -*- lexical-binding: t -*-

;;; Commentary:
;; Org mode visual enhancement module using org-bullets.
;;
;; Features:
;; - Replace default asterisk heading markers with UTF-8 bullets
;; - Better visual hierarchy in org documents
;; - Automatic activation in org-mode buffers
;;
;; Tags:
;; org-mode, visual, ui, bullets

;;; Code:

(use-package org-bullets
  :ensure t
  :hook (org-mode . org-bullets-mode))

(provide 'org__org-bullets)
;;; org__org-bullets.el ends here
