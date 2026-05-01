;;; core-themes.el --- Theme management -*- lexical-binding: t; -*-

;;; Commentary:
;; Sets up the theme load path and loads your default theme.

;;; Code:
(add-to-list 'custom-theme-load-path
             (expand-file-name "themes" user-emacs-directory))

(when (locate-file "nexus-forge-vivid-theme.el" custom-theme-load-path
                   '(".el" ".elc"))
  (load-theme 'nexus-forge-vivid t))

(provide 'core-themes)
;;; core-themes.el ends here
