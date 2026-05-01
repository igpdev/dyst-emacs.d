;;; project-management__treemacs.el --- Treemacs configuration -*- lexical-binding: t -*-

;;; Commentary:
;; Project file explorer with optional icon support, integration with Projectile/Magit, and text scaling.

;;; Code:

;; ============================================================
;; Sections
;; ------------------------------------------------------------
;; ::treemacs        - core treemacs setup
;; ::integrations    - optional treemacs extensions
;; ::icons           - treemacs icons
;; ::scaling         - text scaling for treemacs
;; ============================================================

;; Silence Flycheck / byte-compile warnings
(declare-function treemacs-load-theme "treemacs")

;; ::treemacs
(use-package treemacs
  :defer t
  :bind (:map global-map
              ("M-0"       . treemacs-select-window)
              ("C-x t 1"   . treemacs-delete-other-windows)
              ("C-x t t"   . treemacs)
              ("C-x t B"   . treemacs-bookmark)
              ("C-x t C-t" . treemacs-find-file))
  :config
  (setq treemacs-is-never-other-window t
        treemacs-width 30
        treemacs-is-never-other-window nil))

;; ::integrations
(use-package treemacs-projectile
  :after (treemacs projectile))

(use-package treemacs-magit
  :after (treemacs magit))

;; ::icons
(use-package all-the-icons
  :if (display-graphic-p))

(use-package treemacs-all-the-icons
  :after (treemacs all-the-icons)
  :config
  (treemacs-load-theme "all-the-icons"))

;; ::scaling
(defun my/treemacs-scale ()
  "Make Treemacs text smaller."
  (when (derived-mode-p 'treemacs-mode)
    (text-scale-set -1))) ;; Adjust as needed

(add-hook 'treemacs-mode-hook #'my/treemacs-scale)

(provide 'project-management__treemacs)
;;; project-management__treemacs.el ends here
