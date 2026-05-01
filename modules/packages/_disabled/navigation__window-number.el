;;; navigation__window-number.el --- Window numbering (disabled) -*- lexical-binding: t; -*-

;;; Commentary:
;; Show numbers on windows in the mode line for quick switching.
;;
;; Status: Disabled
;;
;; Installation (manual):
;;   cd ~/.emacs.d/elpa/
;;   wget https://www.emacswiki.org/emacs/download/window-number.el
;;
;; Notes:
;; - This package is not available on MELPA, so it must be installed manually.
;; - Consider replacing with a modern alternative if needed.

;;; Code:
(use-package window-number
  :disabled t
  :load-path "~/.emacs.d/elpa/window-number" ;; adjust if needed
  :config
  (window-number-mode 1))

(provide 'navigation__window-number)
;;; navigation__window-number.el ends here
