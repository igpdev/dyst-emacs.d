;;; web__emmet.el --- Emmet abbreviation expansion for web modes -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for emmet-mode, providing Emmet-style abbreviation
;; expansion (e.g. typing "div>ul>li*3" expands to nested HTML) in
;; web development major modes: tsx-ts-mode, typescript-ts-mode,
;; html-ts-mode, and web-mode.

;;; Code:

(use-package emmet-mode
  :ensure t
  :hook ((tsx-ts-mode typescript-ts-mode html-ts-mode web-mode) . emmet-mode))

(provide 'web__emmet)
;;; web__emmet.el ends here
