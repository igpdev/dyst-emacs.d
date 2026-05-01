;;; snippets__yasnippet.el --- Yasnippet configuration -*- lexical-binding: t -*-

;;; Commentary:
;; Configure yasnippet and yasnippet-snippets for snippet management.
;; Enables global yasnippet mode and sets snippet directories.

;;; Code:

(use-package yasnippet
  :ensure t
  :init
  (yas-global-mode 1)
  :config
  (setq yas-snippet-dirs
        '("~/.emacs.d/snippets"))
  ;; Guard against byte-compile/Flycheck warnings
  (when (fboundp 'yas-reload-all)
    (yas-reload-all)))

(use-package yasnippet-snippets
  :ensure t)

(provide 'snippets__yasnippet)

;;; snippets__yasnippet.el ends here
