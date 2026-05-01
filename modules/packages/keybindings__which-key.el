;;; keybindings__which-key.el --- which-key popup hints -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for which-key, a package that displays available keybindings
;; in a popup.  Enables which-key-mode globally.

;;; Code:
(use-package which-key
  :ensure t
  :config
  ;; Enable which-key globally
  (which-key-mode 1))

(provide 'keybindings__which-key)
;;; keybindings__which-key.el ends here
