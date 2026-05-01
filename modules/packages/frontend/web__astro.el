;;; web__astro.el --- Astro framework support -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for Astro web framework, adding automatic mode
;; association for .astro files to use astro-ts-mode.

;;; Code:

(add-to-list 'auto-mode-alist '("\\.astro\\'" . astro-ts-mode))

(provide 'web__astro)
;;; web__astro.el ends here
