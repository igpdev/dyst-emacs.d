;;; core-org.el --- Org-mode specific core tweaks -*- lexical-binding: t; -*-

;;; Commentary:
;; This file contains Org-mode core tweaks such as source block behavior,
;; Org hooks, and other Org-specific settings.

;;; Code:

;; ============================================================
;; Sections
;; ------------------------------------------------------------
;; ::editing       - source block and selection behavior
;; ::navigation    - folding and outline navigation
;; ============================================================

;; ::editing
(with-eval-after-load 'org
  ;; Org-mode source blocks: TAB acts natively in source buffers
  (when (boundp 'org-src-tab-acts-natively)
    (setq org-src-tab-acts-natively t))
  ;; Allow shift selection in Org-mode buffers
  (when (boundp 'org-support-shift-select)
    (setq org-support-shift-select 'always)))

;; ::navigation
(declare-function outline-up-heading "outline" (arg &optional invisible-ok))
(declare-function outline-hide-subtree "outline" ())

(defun org-fold-outer ()
  "Fold the outer heading of the current subtree."
  (interactive)
  (beginning-of-line)
  (when (string-match "^*+" (thing-at-point 'line t))
    (outline-up-heading 1))
  (outline-hide-subtree))

(provide 'core-org)
;;; core-org.el ends here
