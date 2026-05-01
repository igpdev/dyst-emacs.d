;;; core-paths.el --- Load paths, theme paths, and tags -*- lexical-binding: t; -*-

;;; Commentary:
;; This file configures Emacs paths, including:
;; - load-path additions
;; - Info directory paths
;; - custom theme paths
;; - tags tables
;; Keeps all path configuration in one place for clarity.

;;; Code:

;; Tags
(setq tags-table-list '("~/dev/emacs/TAGS"))

;; Load paths
(add-to-list 'load-path "~/.emacs.d/elpa/")
(add-to-list 'load-path (expand-file-name "lisp" user-emacs-directory))
(add-to-list 'load-path "~/.emacs.d/lisp/ob-aider.el/")

;; Info paths
(add-to-list 'Info-default-directory-list "~/.local/share/info")

;; Custom theme paths
(add-to-list 'custom-theme-load-path "~/.emacs.d/themes/")

(provide 'core-paths)

;;; core-paths.el ends here
