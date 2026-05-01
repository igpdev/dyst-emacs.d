;;; ui__minions.el --- Minions mode-line management -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for Minions, a package to manage minor modes in the mode-line.
;; Enables minions-mode and integrates with Powerline to define custom segments.

;;; Code:
(use-package minions
  :ensure t
  :init
  (minions-mode 1)
  :config
  ;; Define custom Powerline segments only after powerline is loaded
  (with-eval-after-load 'powerline
    (when (and (fboundp 'defpowerline) (boundp 'minions-mode-line-modes))
      (defpowerline powerline-major-mode "")
      (defpowerline powerline-process "")
      (defpowerline powerline-minor-modes minions-mode-line-modes))))

(provide 'ui__minions)
;;; ui__minions.el ends here
