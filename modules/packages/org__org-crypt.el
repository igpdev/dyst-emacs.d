;;; org__org-crypt.el --- Org encryption setup -*- lexical-binding: t -*-

;;; Commentary:
;; Org mode encryption module using org-crypt.
;;
;; Features:
;; - Automatic encryption of entries tagged with :crypt:
;; - Symmetric encryption (password-based)
;; - Auto-encrypt before saving
;; - Prevents inheritance of :crypt: tag to subheadings
;; - Hides encrypted blocks on startup
;;
;; Usage:
;; Tag any org heading with :crypt: to encrypt its content:
;;
;; * Secret Information :crypt:
;; This content will be encrypted when you save the file.
;;
;; Tags:
;; org-mode, encryption, security, privacy

;;; Code:

(require 'org)

(use-package org-crypt
  :ensure nil
  :after org
  :config
  (org-crypt-use-before-save-magic)
  (setq org-tags-exclude-from-inheritance '("crypt"))
  (setq org-crypt-key nil)
  (setq org-hide-block-startup t))

(provide 'org__org-crypt)
;;; org__org-crypt.el ends here
