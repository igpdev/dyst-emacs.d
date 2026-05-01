;;; completion__company.el --- Completion framework -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for the company package.

;;; Code:
(use-package company
  :ensure t
  :hook (after-init . global-company-mode)
  :custom
  (company-idle-delay 0)
  (company-minimum-prefix-length 1)
  (company-backends '(company-capf))
  :custom-face
  (company-echo-common
   ((t (:foreground "green"))))
  (company-scrollbar-bg
   ((t (:background "#308282"))))
  (company-scrollbar-fg
   ((t (:background "green"))))
  ;; Background of tooltip
  (company-tooltip
   ((t (:background "#181d26"))))
  (company-tooltip-annotation
   ((t (:foreground "#4d9797"))))
  ;; Foreground of matching pattern
  (company-tooltip-common
   ((t (:foreground "cyan"))))
  (company-tooltip-selection
   ((t (:background "#166e87")))))

;;; completion__company.el ends here
