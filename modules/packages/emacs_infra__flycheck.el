;;; emacs_infra__flycheck.el --- On-the-fly syntax checking -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for flycheck, providing real-time syntax checking
;; and linting for programming buffers.  Enabled globally via
;; prog-mode-hook with a short error display delay.

;;; Code:

(use-package flycheck
  :ensure t
  :hook (prog-mode . flycheck-mode)
  :bind (("C-c f l" . flycheck-list-errors))
  :config
  (setq flycheck-display-errors-delay 0.3))

(provide 'emacs_infra__flycheck)
;;; emacs_infra__flycheck.el ends here
