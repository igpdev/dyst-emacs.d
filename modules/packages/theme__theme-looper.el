;;; theme__theme-looper.el --- Theme cycling and selection -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for theme-looper, a package that allows easy cycling and
;; selection of Emacs themes.  Provides convenient keybindings for next,
;; previous, random, and direct theme selection.

;;; Code:
(use-package theme-looper
  :ensure t
  :bind
  ("C-}"   . theme-looper-enable-next-theme)
  ("C-{"   . theme-looper-enable-previous-theme)
  ("C-\\"  . theme-looper-enable-random-theme)
  ("C-|"   . theme-looper-select-theme)
  ("C-M-|" . theme-looper-select-theme-from-all))

(provide 'theme__theme-looper)
;;; theme__theme-looper.el ends here
