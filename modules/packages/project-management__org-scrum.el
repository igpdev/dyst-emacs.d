;;; project-management__org-scrum.el --- Org Scrum package configuration  -*- lexical-binding: t; -*-

;;; Commentary:

;; Configuration for org-scrum package, enabling time tracking for
;; completed tasks.

;;; Code:

(use-package org-scrum
  :ensure t
  :config
  (setq org-log-done 'time))

(provide 'project-management__org-scrum)
;;; project-management__org-scrum.el ends here
