;;; editing__csv-mode.el --- CSV editing support -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for csv-mode package.

;;; Code:
(defvar csv-mode-map)  ; silence byte-compiler

(use-package csv-mode
  :ensure t
  :mode "\\.csv\\'"
  :bind (:map csv-mode-map
              ("C-c C-a" . csv-align-fields)
              ("C-c C-s" . csv-sort-fields)))

;;; editing__csv-mode.el ends here
