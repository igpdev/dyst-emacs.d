;;; custom-org.el --- Custom Org workflow helpers -*- lexical-binding: t -*-

;;; Commentary:
;; Custom helper functions and configurations for working with Org mode.
;;
;; Features:
;; - Quick source block insertion templates
;; - Org agenda file configuration
;; - Agenda display settings (12-hour format)
;; - Clock info export for external display (e.g., status bars)
;;
;; Index:
;; ::paths           - Org folder and agenda file paths
;; ::agenda          - Agenda display configuration
;; ::clock-export    - Export clock info to file for external tools
;; ::helpers         - Quick insertion functions for source blocks
;;
;; Tags:
;; org-mode, productivity, agenda, clock, helpers

;;; Code:

(require 'org)
(require 'org-clock)
(require 'org-agenda)

;; ::paths
(defconst org-path (expand-file-name "~/.emacs.d/org/")
  "Base path for Org mode files.")

(setq org-agenda-files
      (list (expand-file-name "gtd.org" org-path)))

;; ::agenda
(setq org-agenda-timegrid-use-ampm t)
(global-set-key (kbd "C-c a") 'org-agenda)

;; ::clock-export
(defun my/export-org-clock-info ()
  "Write the current `org-clock' modeline string to a file."
  (let ((coding-system-for-write 'utf-8-unix))
    (with-temp-file "~/.emacs.d/org-clock-info.txt"
      (insert (if (org-clocking-p)
                  (org-clock-get-clock-string)
                "Org Clock: -")))))

(defvar my/org-clock-timer nil
  "Timer that update the org clock info file.")

(defun my/start-org-clock-timer ()
  "Start the timer to update org-clock-info.txt regularly."
  (unless my/org-clock-timer
    (setq my/org-clock-timer
          (run-at-time t 30 #'my/export-org-clock-info))))

(defun my/stop-org-clock-timer ()
  "Stop the timer that update org-clock-info.txt."
  (when my/org-clock-timer
    (cancel-timer my/org-clock-timer)
    (setq my/org-clock-timer nil)))

(add-hook 'org-clock-in-hook
          (lambda ()
            (my/export-org-clock-info)
            (my/start-org-clock-timer)))

(add-hook 'org-clock-out-hook
          (lambda ()
            (my/export-org-clock-info)
            (my/stop-org-clock-timer)))

(add-hook 'org-clock-cancel-hook
          (lambda ()
            (my/export-org-clock-info)
            (my/stop-org-clock-timer)))

;; ::helpers
(defun ebs ()
  "Insert an Emacs Lisp Org Babel source block."
  (interactive)
  (insert "#+BEGIN_SRC emacs-lisp")
  (open-line 2)
  (forward-line 2)
  (insert "#+END_SRC")
  (forward-line -1))


(defun my/org-get-keyword (key)
  "Get Org file keyword value for KEY."
  (save-excursion
    (goto-char (point-min))
    (when (re-search-forward (format "^#\\+%s: \\(.*\\)" key) nil t)
      (string-trim (match-string 1)))))

(defun my/org-set-keyword (key value)
  "Set Org file keyword KEY to VALUE."
  (save-excursion
    (goto-char (point-min))
    (if (re-search-forward (format "^#\\+%s:" key) nil t)
        (progn
          (kill-line)
          (insert (format " %s" value)))
      (goto-char (point-min))
      (insert (format "#+%s: %s\n" key value)))))

(defun my/org-generate-story-id ()
  "Generate sequential story ID like PG-001 using PROJECT_ID."
  (interactive)
  (let* ((project-id (or (my/org-get-keyword "PROJECT_ID") "XX"))
         (counter (string-to-number
                   (or (my/org-get-keyword "STORY_COUNTER") "0")))
         (next (1+ counter))
         (story-id (format "%s-%03d" project-id next)))

    ;; Update counter
    (my/org-set-keyword "STORY_COUNTER" (number-to-string next))

    ;; Insert if interactive
    (when (called-interactively-p 'interactive)
      (insert story-id))

    story-id))

(provide 'custom-org)
;;; custom-org.el ends here
