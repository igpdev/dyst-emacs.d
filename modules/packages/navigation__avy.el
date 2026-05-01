;;; navigation__avy.el --- Jump to visible text -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for the avy package.

;;; Code:
(use-package avy
  :ensure t
  :bind
  (("C-:"   . avy-goto-char)
   ("C-'"   . avy-goto-char-2)
   ("M-g f" . avy-goto-line)
   ("M-g w" . avy-goto-word-1)))

;;; navigation__avy.el ends here
