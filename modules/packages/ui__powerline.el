;;; ui__powerline.el --- Powerline status bar configuration -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for Powerline, a fancy mode-line enhancement.
;; Sets the default theme and the separator style.

;;; Code:
(use-package powerline
  :ensure t
  :config
  (powerline-default-theme)
  (setq powerline-default-separator 'wave))

(provide 'ui__powerline)
;;; ui__powerline.el ends here
