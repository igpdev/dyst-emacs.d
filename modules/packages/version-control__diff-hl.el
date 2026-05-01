;;; version-control__diff-hl.el --- Git diff indicators -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for the diff-hl package.
;; Shows Git diff indicators in the fringe for buffers and Dired.

;;; Code:
(use-package diff-hl
  :ensure t
  :hook ((prog-mode . diff-hl-mode)
         (text-mode . diff-hl-mode)
         (dired-mode . diff-hl-dired-mode))
  :config
  (diff-hl-flydiff-mode)
  :custom-face
  (diff-hl-insert ((t (:background "#2ea043" :foreground "#2ea043"))))
  (diff-hl-change ((t (:background "#1f6feb" :foreground "#1f6feb"))))
  (diff-hl-delete ((t (:background "#da3633" :foreground "#da3633")))))

(provide 'version-control__diff-hl)
;;; version-control__diff-hl.el ends here
