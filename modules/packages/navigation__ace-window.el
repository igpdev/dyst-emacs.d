;;; navigation__ace-window.el --- Fast window switching with ace-window -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for ace-window, a package that allows quick window switching.
;; Binds "M-o" to ace-window and enables the dispatch menu always.

;;; Code:
(use-package ace-window
  :ensure t
  :bind (("M-o" . ace-window))
  :config
  (setq aw-dispatch-always t))

(provide 'navigation__ace-window)
;;; navigation__ace-window.el ends here
