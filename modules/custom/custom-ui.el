;;; custom-ui.el --- Custom UI workflow helpers -*- lexical-binding: t -*-

;;; Commentary:
;; Custom functions for UI and buffer management workflows.

;;; Code:

;; ============================================================
;; Sections
;; ------------------------------------------------------------
;; ::reload        - reload Emacs configuration
;; ::buffers       - buffer management utilities
;; ::margins       - window margin and reading layout helpers
;; ============================================================

;; ::reload
(defun reload-emacs ()
  "Reload Emacs config and all .el files in ~/.emacs.d/lisp/."
  (interactive)
  (load-file "~/.emacs.d/init.el")
  (let ((lisp-dir (expand-file-name "~/.emacs.d/lisp/")))
    (when (file-directory-p lisp-dir)
      (dolist (file (directory-files-recursively lisp-dir "\\.el$"))
        (load-file file))))
  (message "Emacs config and lisp/ reloaded."))

(global-set-key (kbd "C-x c r") #'reload-emacs)

;; ::buffers
(defun kill-all-buffers ()
  "Kill all buffers except *scratch* and *Messages*."
  (interactive)
  (dolist (buf (buffer-list))
    (let ((name (buffer-name buf)))
      (unless (member name '("*scratch*" "*Messages*"))
        (kill-buffer buf))))
  (message "All buffers killed (except *scratch* and *Messages*)."))

(global-set-key (kbd "C-x c k") #'kill-all-buffers)

;; ::margins
(defun xah-toggle-margin-right ()
  "Toggle the right margin between `fill-column' or window width.
Convenient when reading novels or documentation."
  (interactive)
  (if (null (cdr (window-margins)))
      (set-window-margins nil 0 (- (window-body-width) fill-column))
    (set-window-margins nil 0 0)))

(global-set-key (kbd "C-c m") #'xah-toggle-margin-right)

(provide 'custom-ui)
;;; custom-ui.el ends here
