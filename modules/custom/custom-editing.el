;;; custom-editing.el --- Custom Editing functions and tweaks -*- lexical-binding: t; -*-

;;; Commentary:
;; Custom functions for editing behavior, visual feedback, and insertion helpers.

;;; Code:

;; ============================================================
;; Sections
;; ------------------------------------------------------------
;; ::bell          - visual bell function
;; ::mode-line     - mode line customizations
;; ::goto          - go to line with feedback
;; ::movement      - quick movement keybindings
;; ::newlines      - open line helpers
;; ::jumps         - jump to delimiters
;; ::parens        - parenthesis matching helpers
;; ::insertion     - duplicate line, semicolon/colon/underscore insertion
;; ::cleanup       - buffer cleanup and comment/uncomment helpers
;; ============================================================

;; ::bell
(defun visible-bell ()
  "Friendlier visual bell effect."
  (invert-face 'mode-line)
  (run-with-timer 0.1 nil 'invert-face 'mode-line))

(setq visible-bell nil
      ring-bell-function 'visible-bell)

;; ::mode-line
;; Show buffer position in mode line as percentage
(setcar mode-line-position
        '(:eval (format "%3d%%" (/ (window-start) 0.01 (point-max)))))

;; ::goto
(defun goto-line-with-feedback ()
  "Show line numbers temporarily while prompting for the line number."
  (interactive)
  (unwind-protect
      (progn
        (display-line-numbers-mode 1)
        (let ((line (read-number "Goto line: ")))
          (goto-char (point-min))
          (forward-line (1- line))))
    (display-line-numbers-mode -1)))

(global-set-key [remap goto-line] 'goto-line-with-feedback)

;; ::movement
(global-set-key (kbd "C-n")
                (lambda ()
                  (interactive)
                  (ignore-errors (forward-line 5))))

(global-set-key (kbd "C-p")
                (lambda ()
                  (interactive)
                  (ignore-errors (forward-line -5))))

(global-set-key (kbd "C-s-f")
                (lambda ()
                  (interactive)
                  (ignore-errors (forward-char 5))))

(global-set-key (kbd "C-s-b")
                (lambda ()
                  (interactive)
                  (ignore-errors (backward-char 5))))

;; ::newlines
(global-set-key (kbd "M-n")
                (lambda ()
                  (interactive)
                  (end-of-line)
                  (open-line 1)
                  (recenter)
                  (indent-according-to-mode)
                  (forward-line 1)
                  (indent-according-to-mode)))

;; ::jumps
(defun my/jump-inside-quotes ()
  "Jump to the inside of the first double quotes on current line."
  (interactive)
  (beginning-of-line)
  (when (search-forward "\"" (line-end-position) t)
    (forward-char 0)))

(defun my/jump-inside-single-quotes ()
  "Jump to the inside of the first single quotes on current line."
  (interactive)
  (beginning-of-line)
  (when (search-forward "'" (line-end-position) t)
    (forward-char 0)))

(defun my/jump-inside-parenthesis ()
  "Jump to the inside of the first parenthesis on current line."
  (interactive)
  (beginning-of-line)
  (when (search-forward "(" (line-end-position) t)
    (forward-char 0)))

;; ::parens
(defun show-matching-paren-offscreen (orig-fun)
  "Show matching paren in echo area if offscreen.
ORIG-FUN is the original `show-paren-function'."
  (funcall orig-fun)
  (let* ((cb (char-before (point)))
         (matching-text (and cb
                             (char-equal (char-syntax cb) ?\) )
                             (blink-matching-open))))
    (when matching-text (message matching-text))))

(advice-add 'show-paren-function :around #'show-matching-paren-offscreen)

;; ::insertion
;; Duplicate line
(defun duplicate-line ()
  "Duplicate current line below."
  (interactive)
  (move-beginning-of-line 1)
  (kill-line)
  (yank)
  (open-line 1)
  (forward-line 1)
  (yank))
(global-set-key (kbd "s-d") 'duplicate-line)

;; Insert semicolon without newline
(defun maio/semicolon ()
  "Insert a semicolon at the end of line."
  (interactive)
  (end-of-line)
  (insert ";"))
(global-set-key (kbd "C-.") 'maio/semicolon)

;; Insert semicolon with newline
(defun maio/semicolon2 ()
  "Insert a semicolon at end of line, add newline, recenter."
  (interactive)
  (end-of-line)
  (insert ";")
  (newline-and-indent)
  (recenter))
(global-set-key (kbd "C-,") 'maio/semicolon2)

;; Insert underscore
(global-set-key (kbd "C-;")
                (lambda ()
                  (interactive)
                  (insert "_")))

;; ::cleanup
(defun cleanup-buffer-safe ()
  "Perform safe operations on whitespace in buffer.  Does not indent buffer."
  (interactive)
  (untabify (point-min) (point-max))
  (delete-trailing-whitespace)
  (set-buffer-file-coding-system 'utf-8))

;; FIXED: quote the hook symbol
(add-hook 'before-save-hook 'cleanup-buffer-safe)

(defun cleanup-buffer ()
  "Perform a bunch of operations on whitespace in buffer, including indentation."
  (interactive)
  (cleanup-buffer-safe)
  ;; FIXED: quote the function symbol
  (funcall 'indent-region (point-min) (point-max)))

(global-set-key (kbd "C-c n") 'cleanup-buffer)

;; Comment/uncomment current line
(defun cf-comment-on-line ()
  "Comment or uncomment current line."
  (interactive)
  (save-excursion
    (beginning-of-line)
    (let ((start (point)))
      (end-of-line)
      (comment-or-uncomment-region start (point)))))
(global-set-key (kbd "C-c C-.") 'cf-comment-on-line)

(provide 'custom-editing)
;;; custom-editing.el ends here
