;;; ui__all-the-icons.el --- all-the-icons configuration -*- lexical-binding: t -*-

;;; Commentary:
;; UI icons support and automatic font installation (GUI only).

;;; Code:

(use-package all-the-icons
  :if (display-graphic-p)
  :config
  (setq all-the-icons-scale-factor 1.0)
  (unless (find-font (font-spec :name "all-the-icons"))
    (all-the-icons-install-fonts t)))

(provide 'ui__all-the-icons)
;;; ui__all-the-icons.el ends here
