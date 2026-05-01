;;; core-editing.el --- Editing behavior and defaults -*- lexical-binding: t; -*-
;;; Commentary:
;; Global editing behavior, defaults, and usability tweaks.
;;; Code:

;; ============================================================
;; Sections
;; ------------------------------------------------------------
;; ::defaults           — tab width, indentation
;; ::pairs-and-matching — parenthesis matching and auto-pairing
;; ::backups            — backup and lock file behavior
;; ::synchronization    — auto-revert and file sync
;; ::save-hooks         — save hook
;; ============================================================

;; ::defaults
(setq-default tab-width 4)

;; ::pairs-and-matching
;; Highlight matching parentheses
(show-paren-mode t)
;; Automatically insert matching delimiters
(electric-pair-mode t)

;; ::backups
(setq make-backup-files nil)
(setq create-lockfiles nil)

;; ::synchronization
;; Auto-refresh buffers when files change on disk
(global-auto-revert-mode 1)

;; ::save-hooks
(add-hook 'before-save-hook #'delete-trailing-whitespace)

(provide 'core-editing)
;;; core-editing.el ends here
