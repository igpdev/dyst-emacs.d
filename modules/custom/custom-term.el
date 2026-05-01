;;; custom-term.el --- Custom term-mode workflow helpers -*- lexical-binding: t -*-

;;; Commentary:
;; Custom keybindings and helpers for term-mode.

;;; Code:

;; ============================================================
;; Sections
;; ------------------------------------------------------------
;; ::declarations  - forward declarations for byte-compiler
;; ::keybindings   - custom term-mode keybindings
;; ::launcher      - project-aware terminal launcher
;; ::hooks         - hook installations
;; ============================================================

;; ::declarations
(declare-function term-send-raw-string "term" (chars))
(declare-function projectile-project-root "projectile" ())
(defvar term-raw-escape-map)

;; ::keybindings
(defun ash-term-hooks ()
  "Custom keybindings for term-mode."
  ;; dabbrev-expand in term
  (define-key term-raw-escape-map "/"
    (lambda ()
      (interactive)
      (let ((beg (point)))
        (dabbrev-expand nil)
        (kill-region beg (point)))
      (term-send-raw-string (substring-no-properties (current-kill 0)))))
  ;; yank in term (bound to C-c C-y)
  (define-key term-raw-escape-map "\C-y"
    (lambda ()
      (interactive)
      (term-send-raw-string (current-kill 0)))))

;; ::launcher
(defun my-term ()
  "Open terminal buffer in vertical split below at projectile root."
  (interactive)
  (let* ((project-root (if (fboundp 'projectile-project-root)
                           (projectile-project-root)
                         default-directory))
         (default-directory project-root)
         (term-buffer-name (format "*terminal<%s>*" (file-name-nondirectory
                                                     (directory-file-name project-root)))))
    ;; Split window horizontally (below current window)
    (split-window-below)
    ;; Move to the new window
    (other-window 1)
    ;; Resize to 1/3 height + 3 extra lines
    (window-resize nil (- (+ (/ (window-height) 3) 3) (window-height)))
    ;; Start terminal in project root
    (if (get-buffer term-buffer-name)
        (switch-to-buffer term-buffer-name)
      (term "/bin/bash")
      (rename-buffer term-buffer-name))))

;; ::hooks
(with-eval-after-load 'term
  (add-hook 'term-mode-hook 'ash-term-hooks))

(global-set-key (kbd "C-x c-t") 'my-term)

(provide 'custom-term)
;;; custom-term.el ends here
