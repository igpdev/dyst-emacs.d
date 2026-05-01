;;; custom-ctime-management__gtd.el --- GTD time tracking helpers -*- lexical-binding: t -*-

;;; Commentary:
;; Getting Things Done (GTD) helpers for Org mode columnview tables.
;;
;; Features:
;; - Parse and sum Estimated/CLOCKSUM times from columnview tables
;; - Update Daily Report totals automatically
;; - Refresh columnview tables and update totals with delay
;;
;; Index:
;; ::parsing         - Time string parsing utilities
;; ::summation       - Table time summation functions
;; ::formatting      - Time formatting helpers
;; ::report-update   - Daily Report total line updates
;; ::keybindings     - Key bindings for GTD functions
;;
;; Tags:
;; org-mode, gtd, time-tracking, columnview, reporting

;;; Code:

(require 'org)

;;; ::parsing

(defun parse-time-to-minutes (time-str)
  "Parse a time string TIME-STR in H:MM format into total minutes as integer.
Returns 0 if TIME-STR is nil or empty."
  (if (or (null time-str) (string= time-str ""))
      0
    (let* ((parts (split-string time-str ":"))
           (h (string-to-number (car parts)))
           (m (string-to-number (cadr parts))))
      (+ (* h 60) m))))

;;; ::summation

(defun sum-times-from-table ()
  "Sum Estimated and CLOCKSUM times from the columnview table in the current narrowed region.
Returns a cons cell (ESTIMATED-MINUTES . WORKED-MINUTES)."
  (let ((estimated 0)
        (worked 0))
    ;; Match lines with | ... | ... | Estimated | CLOCKSUM |
    ;; Estimated is expected in H:MM, CLOCKSUM also H:MM or empty
    (goto-char (point-min))
    (while (re-search-forward
            "^|[^|]+|[^|]+| *\\([0-9]+:[0-9][0-9]\\) *| *\\([0-9]*:[0-9][0-9]\\)? *|"
            nil t)
      (let* ((est-str (match-string 1))
             ;; CLOCKSUM might be empty or missing, so we try to get the whole clocksum string:
             (clocksum-str (match-string 2))
             ;; Clean up clocksum: if empty string or just ":" or incomplete, treat as 0
             (clocksum-str-clean (if (or (null clocksum-str)
                                         (string= clocksum-str "")
                                         (string= clocksum-str ":"))
                                     ""
                                   clocksum-str)))
        (setq estimated (+ estimated (parse-time-to-minutes est-str)))
        (setq worked (+ worked (parse-time-to-minutes clocksum-str-clean)))))
    (cons estimated worked)))

;;; ::formatting

(defun format-minutes-to-time (minutes)
  "Format MINUTES integer to H:MM string."
  (format "%d:%02d" (/ minutes 60) (% minutes 60)))

;;; ::report-update

(defun update-total-line (label time-str)
  "Find and replace the TOTAL line with LABEL and TIME-STR in current buffer narrowing."
  (goto-char (point-min))
  (when (re-search-forward (format "^#\\+TOTAL %s:.*$" label) nil t)
    (replace-match (format "#+TOTAL %s: %s" label time-str))))

(defun update-daily-report-totals ()
  "Update #+TOTAL Estimated and #+TOTAL Worked lines under '** Daily Report' section."
  (interactive)
  (save-excursion
    (goto-char (point-min))
    ;; Find the Daily Report section heading
    (when (re-search-forward "^\\*\\* Daily Report" nil t)
      (let ((section-start (point))
            section-end totals est-time work-time)
        ;; Find end of section (next ** heading or buffer end)
        (setq section-end (or (save-excursion
                                (when (re-search-forward "^\\*\\*" nil t)
                                  (match-beginning 0)))
                              (point-max)))
        ;; Narrow to the Daily Report section only
        (save-restriction
          (narrow-to-region section-start section-end)
          ;; Sum times from the table(s) in this section
          (setq totals (sum-times-from-table))
          (setq est-time (format-minutes-to-time (car totals)))
          (setq work-time (format-minutes-to-time (cdr totals)))
          ;; Update the total lines
          (update-total-line "Estimated" est-time)
          (update-total-line "Worked" work-time))))))

(defun refresh-daily-report-table-and-update-totals ()
  "Refresh the columnview table inside '** Daily Report' and update the totals.
Adds a short delay before updating totals to allow refresh to complete."
  (interactive)
  (save-excursion
    (goto-char (point-min))
    (when (re-search-forward "^\\*\\* Daily Report" nil t)
      (let ((section-start (point))
            section-end)
        (setq section-end (or (save-excursion
                                (when (re-search-forward "^\\*\\*" nil t)
                                  (match-beginning 0)))
                              (point-max)))
        (save-restriction
          (narrow-to-region section-start section-end)
          (goto-char (point-min))
          (when (re-search-forward "^#\\+BEGIN:" nil t)
            (org-ctrl-c-ctrl-c)
            ;; Delay update to ensure columnview refresh finishes
            (run-at-time
             "0.5 sec" nil
             (lambda ()
               (save-excursion
                 (update-daily-report-totals))))))))))

;;; ::keybindings

(define-key org-mode-map (kbd "C-c k u") #'refresh-daily-report-table-and-update-totals)

(provide 'custom-time-management__gtd)
;;; custom-time-management__gtd.el ends here
