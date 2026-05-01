;;; completion__ivy-rich.el --- Ivy-rich enhancement for Ivy -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for Ivy-rich, which enhances the display of candidates in Ivy buffers.
;; Requires Ivy to be loaded first.  Enables richer formatting for completion candidates.

;;; Code:
(use-package ivy-rich
  :ensure t
  :after ivy
  :init
  (ivy-rich-mode 1)
  :config
  ;; Set formatting function only if it exists, to avoid compile-time warnings
  (with-eval-after-load 'ivy
    (when (fboundp 'ivy-format-function-line)
      (setcdr (assq t ivy-format-functions-alist) #'ivy-format-function-line))))

;;; completion__ivy-rich.el ends here
