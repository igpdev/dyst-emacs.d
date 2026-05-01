;;; core-dired.el --- Core Dired configuration -*- lexical-binding: t -*-

;;; Commentary:
;; Core Dired settings including dired-x, omit patterns, and display preferences.

;;; Code:

;; Load built-in dired-x for dired-omit functionality
(require 'dired-x)

;; Show directories first (requires GNU ls)
(setq dired-listing-switches "-alh")

;; Enable hiding details and omitting files
(add-hook 'dired-mode-hook #'dired-hide-details-mode)
(add-hook 'dired-mode-hook #'dired-omit-mode)

;; Safe omit regex: hide most dotfiles and autosave files, but not .env/.environment
(setq dired-omit-files
      (rx (or (seq bol "." (not (or "e")))          ; hide dotfiles except those starting with "e"
              (seq bol "." "e" (not (or "n")))      ; hide .e* except .env/.environment
              (seq bol "#" (* any) "#"))))          ; autosave files

;; Add additional omitted directories
(setq dired-omit-files
      (concat dired-omit-files "\\|^bin$\\|^obj$"))

(provide 'core-dired)
;;; core-dired.el ends here
