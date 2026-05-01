;;; custom-dired.el --- Custom Dired workflow helpers -*- lexical-binding: t; -*-

;;; Commentary:
;; Custom functions for Dired workflow enhancements, including:
;; - Sorting directories with underscores first
;; - Collapsing the first line to a short folder display
;; - Navigation to top/bottom in Dired buffers
;; - Move file helper

;;; Code:

;; ============================================================
;; Contents
;; ------------------------------------------------------------
;; ::sorting          — custom directory sorting in Dired
;; ::collapse         — collapse first line in Dired buffer
;; ::navigation       — move to top/bottom in Dired buffer
;; ::file-operations  — move buffer file to new location
;; ::hooks            — add hooks to Dired readin
;; ============================================================

;; ------------------------------------------------------------
;; ::sorting
;; ------------------------------------------------------------
(declare-function dired-get-filename "dired" (&optional localp no-error-if-not-filep))

(defun my-dired-sort-directories ()
  "Sort directories in Dired: '_' prefixed first, then other dirs, then files."
  (when (eq major-mode 'dired-mode)
    (let ((inhibit-read-only t))
      (save-excursion
        (goto-char (point-min))
        (forward-line 2) ;; skip header
        (sort-subr nil 'forward-line 'end-of-line
                   (lambda ()
                     (let* ((file (dired-get-filename nil t))
                            (is-dir (and file (file-directory-p file)))
                            (basename (and file (file-name-nondirectory file))))
                       (cond
                        ((and is-dir basename (string-prefix-p "_" basename)) "0")
                        (is-dir "1")
                        (t "2"))))
                   nil
                   (lambda (a b) (string< a b)))))))

;; ------------------------------------------------------------
;; ::collapse
;; ------------------------------------------------------------
(defun my-dired-collapse-first-line ()
  "Replace the first line in Dired buffer with .../folder."
  (when (eq major-mode 'dired-mode)
    (let ((inhibit-read-only t))
      (save-excursion
        (goto-char (point-min))
        (when (looking-at "^  \\(.+\\):$")
          (let ((dir (match-string 1)))
            (delete-region (line-beginning-position) (line-end-position))
            (insert "  .../" (file-name-nondirectory (directory-file-name dir)) ":")))))))


;; ------------------------------------------------------------
;; ::navigation
;; ------------------------------------------------------------
(declare-function dired-next-line "dired" (arg))

(defun dired-back-to-top ()
  "Move to the top of the Dired buffer (skip header lines)."
  (interactive)
  (goto-char (point-min))
  (dired-next-line 3))

(global-set-key (kbd "C-c <") 'dired-back-to-top)

(defun dired-jump-to-bottom ()
  "Move to the last file line in the Dired buffer."
  (interactive)
  (goto-char (point-max))
  (dired-next-line -1))

(global-set-key (kbd "C-c >") 'dired-jump-to-bottom)


;; ------------------------------------------------------------
;; ::file-operations
;; ------------------------------------------------------------
(defun move-file (new-location)
  "Move current buffer file to NEW-LOCATION and delete the old file."
  (interactive (list (expand-file-name
                      (if buffer-file-name
                          (read-file-name "Move file to: ")
                        (read-file-name "Move file to: "
                                        default-directory
                                        (expand-file-name (file-name-nondirectory (buffer-name))
                                                          default-directory))))))
  (when (file-exists-p new-location)
    (delete-file new-location))
  (let ((old-location (and buffer-file-name (expand-file-name buffer-file-name))))
    (message "Old file: %s  New file: %s" old-location new-location)
    (write-file new-location t)
    (when (and old-location
               (file-exists-p new-location)
               (not (string-equal old-location new-location)))
      (delete-file old-location))))

(bind-key "C-x C-m" #'move-file)


;; ------------------------------------------------------------
;; ::hooks
;; ------------------------------------------------------------
;; Apply sorting and collapsing automatically after Dired readin
(with-eval-after-load 'dired
  (add-hook 'dired-after-readin-hook #'my-dired-sort-directories)
  (add-hook 'dired-after-readin-hook #'my-dired-collapse-first-line))

(provide 'custom-dired)
;;; custom-dired.el ends here
