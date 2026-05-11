;;; version-control__magit.el --- Git porcelain interface -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for the magit package.

;;; Code:
(use-package magit
  :ensure t
  :custom
  (magit-completing-read-function #'ivy-completing-read))
;;; version-control__magit.el ends here
