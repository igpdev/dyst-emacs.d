;;; custom-packages.el --- Custom package helper functions -*- lexical-binding: t; -*-

;;; Commentary:
;; Functions related to managing and checking packages interactively.
;; Example: check if a package is installed and prompt the user to install it.

;;; Code:

(defun check-package (&rest packages)
  "Ensure each package in PACKAGES is installed.
If a package is missing, prompt the user to install it."
  (mapc (lambda (pkg)
          (unless (package-installed-p pkg)
            (when (y-or-n-p (format "Package %s missing. Install? " pkg))
              (package-install pkg))))
        packages))

(provide 'custom-packages)

;;; custom-packages.el ends here
