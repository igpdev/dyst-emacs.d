;;; editing__rainbow-csv-mode.el --- Rainbow-colored CSV columns -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for rainbow-csv package.
;; Install directly from GitHub repository using VC.

;;; Code:
(defvar csv-mode-map)                   ; silence byte-compiler warning
(defvar tsv-mode-map)                   ; silence byte-compiler warning

(use-package rainbow-csv
  :vc (:url "https://github.com/emacs-vs/rainbow-csv.git" :rev :newest)
  :hook (csv-mode-hook . rainbow-csv-mode)
  :bind (:map csv-mode-map
              ("C-c C-c" . rainbow-csv-mode)))

;;; editing__rainbow-csv-mode.el ends here
