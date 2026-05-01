;;; custom-project-management__scrum-flow.el --- Custom Scrum Flow functions  -*- lexical-binding: t; -*-

;; Copyright (C) 2026

;; Author: Your Name
;; Keywords: project-management, org, scrum

;; This file is not part of GNU Emacs.

;; This program is free software; you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with this program.  If not, see <https://www.gnu.org/licenses/>.

;;; Commentary:

;; Custom Scrum Flow functions for personal project management.
;; Provides card creation, scrum board management, and simple item
;; insertion.
;;
;; Keybindings:
;;   C-c i    - Insert a BACKLOG card with project ID
;;   C-c s i  - Insert a simple BACKLOG item

;;; Code:

(require 'org)

;;; Scrum Card With Project ID

(defun my/org-get-prefix ()
  "Get the project ID prefix from the #+ID: keyword in the Org file."
  (let ((id-entry (org-collect-keywords '("ID"))))
    (if (and id-entry (car id-entry))
        (upcase (cadr (car id-entry)))
      "PROJ")))

(defun my/org-generate-id (prefix)
  "Generate a unique ID with PREFIX and a 4-digit random number."
  (format "%s-%04d" prefix (random 10000)))

(defun my/org-insert-card (title)
  "Insert an Org BACKLOG card using the project prefix and generated ID.
TITLE is the card title."
  (interactive "sCard Title: ")
  (let* ((prefix (my/org-get-prefix))
         (id (my/org-generate-id prefix))
         ;; Remember starting position before insertion
         (beg (point)))

    ;; Insert the card template
    (org-end-of-subtree t t)
    (insert (format "** BACKLOG %s %s\n" id title))
    (insert ":PROPERTIES:\n")
    (insert (format ":ID:       %s\n" id))
    (insert (format ":Created:  %s\n" (format-time-string "[%Y-%m-%d %a]")))
    (insert ":Effort:   \n:Owner:    \n:END:\n\n")
    (insert "*** Description\n")
    (insert "As a: \nI want: \nSo that: \n\n")
    (insert "*** Subtasks\n- [ ] \n\n")
    (insert "*** Comments\n\n")
    (insert "*** Notes\n\n")
    (insert "*** References\n\n")

    ;; Fold the newly inserted card
    (goto-char beg)
    (org-next-visible-heading 1)
    (org-fold-subtree t)

    ;; Update scrum-board dynamic block
    (save-restriction
      (widen)
      (save-excursion
        (goto-char (point-min))
        (when (re-search-forward "^#\\+BEGIN: scrum-board$" nil t)
          (beginning-of-line)
          (let ((db-begin (point)))
            (when (re-search-forward "^#\\+END:" nil t)
              (goto-char db-begin)
              (org-update-dblock)
              (message "Scrum board updated successfully"))))))

    (end-of-line)))  ;; Move to end of heading line

;; Optional keybinding for quick insertion
(global-set-key (kbd "C-c i") #'my/org-insert-card)

;;; Insert Scrum Headers

(defun sf/org-insert-scrum-headers ()
  "Insert standard Org-mode headers for Scrum board support."
  (interactive)
  (insert "#+TODO: BACKLOG TODO IN_PROGRESS CODE_REVIEW QA | DONE REJECTED\n")
  (insert "#+TAGS: feature bug urgent low-priority\n")
  (insert "#+STARTUP: fold\n"))

;;; Insert Simple Item

(defun sf/org-ensure-scrum-board ()
  "Ensure a scrum-board dynamic block exists near the top of the buffer.
If not found, insert it after TODO/TAGS/STARTUP lines with a heading
* Board."
  (save-excursion
    (goto-char (point-min))
    (if (re-search-forward "^#\\+BEGIN: scrum-board$" nil t)
        t  ;; scrum-board exists, do nothing
      ;; Not found, create it
      (progn
        ;; Find after the last of these three lines: TODO, TAGS, STARTUP
        (goto-char (point-min))
        (let ((pos (point)))
          (dolist (keyword '("TODO" "TAGS" "STARTUP"))
            (when (re-search-forward (concat "^#\\+" keyword ":") nil t)
              (setq pos (point))))
          (goto-char pos)
          (forward-line 1)
          ;; Insert board heading and scrum-board block
          (insert "* Board\n"
                  "#+BEGIN: scrum-board\n"
                  "#+END:\n\n")
          (message "Scrum board block created")
          t)))))

(defun sf/org-update-scrum-board ()
  "Update the scrum-board dynamic block in the current buffer."
  (save-restriction
    (widen)
    (save-excursion
      (goto-char (point-min))
      (when (re-search-forward "^#\\+BEGIN: scrum-board$" nil t)
        (beginning-of-line)
        (let ((db-begin (point)))
          (when (re-search-forward "^#\\+END:" nil t)
            (goto-char db-begin)
            (org-update-dblock)
            (message "Scrum board updated successfully")))))))

(defun sf/org-insert-simple-item (title)
  "Insert a simple Org item heading at point at the correct level.
TITLE is the heading text after \='BACKLOG\='.  Only includes
:Created: property.  Ensures scrum-board dynamic block exists and
updates it after insertion."
  (interactive "sItem Title: ")
  (let* ((cur-level (org-current-level))
         (next-level (save-excursion
                       (org-next-visible-heading 1)
                       (org-current-level)))
         (insert-level (if (and next-level (> next-level cur-level))
                           next-level
                         (1+ cur-level)))
         (beg (point)))
    ;; Insert heading at point
    (insert (make-string insert-level ?*) " BACKLOG " title "\n")
    (insert ":PROPERTIES:\n")
    (insert (format ":Created:  %s\n" (format-time-string "[%Y-%m-%d %a]")))
    (insert ":END:\n\n")
    ;; Fold the inserted heading
    (goto-char beg)
    (org-fold-subtree t)
    (end-of-line)

    ;; Ensure scrum board exists (creates if needed)
    (sf/org-ensure-scrum-board)

    ;; Update scrum board dynamic block
    (sf/org-update-scrum-board)))

;; Keybinding: C-c s i
(global-set-key (kbd "C-c s i") #'sf/org-insert-simple-item)

(provide 'custom-project-management__scrum-flow)
;;; custom-project-management__scrum-flow.el ends here
