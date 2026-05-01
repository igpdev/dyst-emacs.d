;;; editing__hide-show.el --- Code folding with hs-minor-mode -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for hide/show (hs-minor-mode), enabling code folding
;; for Python buffers to collapse/expand functions and classes.

;;; Code:

;; Enable hs-minor-mode in Python for code folding (e.g., hide/show functions or classes)
(add-hook 'python-mode-hook (lambda () (hs-minor-mode 1)))

(provide 'editing__hide-show)
;;; editing__hide-show.el ends here
