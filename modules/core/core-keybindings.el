;;; core-keybindings.el --- Built-in keybinding configurations -*- lexical-binding: t; -*-
;;; Commentary:
;; Global keybindings using only built-in Emacs functions.
;;; Code:

;; ============================================================
;; Sections
;; ------------------------------------------------------------
;; ::navigation    — window and buffer navigation
;; ::files         — file and directory operations
;; ============================================================

;; ::files
;; Move up one directory in dired
(global-set-key [?\C-x ?\C-u] 'dired-up-directory)

;; ::navigation
;; Window navigation (windmove)
(global-set-key (kbd "C-x M-h") 'windmove-left)
(global-set-key (kbd "C-x M-j") 'windmove-down)
(global-set-key (kbd "C-x M-k") 'windmove-up)
(global-set-key (kbd "C-x M-l") 'windmove-right)

;; Buffer navigation
(global-set-key (kbd "C-x n") 'switch-to-next-buffer)
(global-set-key (kbd "C-x p") 'switch-to-prev-buffer)

(provide 'core-keybindings)
;;; core-keybindings.el ends here
