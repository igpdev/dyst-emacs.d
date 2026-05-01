;;; backend__python-formatting.el --- Python formatting with black and isort -*- lexical-binding: t; -*-

;;; Commentary:
;; Automatically formats Python buffers before saving using black and isort.
;; Black is run with --quiet, isort with --profile black.

;;; Code:

(defun python-format-before-save ()
  "Format Python buffer with black and isort before saving."
  (when (eq major-mode 'python-mode)
    (call-process "black" nil nil nil "--quiet" (buffer-file-name))
    (call-process "isort" nil nil nil "--profile" "black" (buffer-file-name))))

(add-hook 'before-save-hook #'python-format-before-save)

(provide 'backend__python-formatting)
;;; backend__python-formatting.el ends here
