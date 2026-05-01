;;; backend__pyvenv.el --- Python virtualenv management -*- lexical-binding: t; -*-
;;; Commentary:
;; Enables pyvenv-tracking-mode for automatic virtualenv activation.
;; Works for any Python project (Django, FastAPI, scripts, etc.).
;;
;; How it works:
;;   pyvenv-tracking-mode watches the active buffer and auto-activates
;;   the virtualenv by looking for a .venv/ or .python-version file
;;   walking up from the current file's directory.
;;
;; Convention: keep your virtualenv in .venv/ at the project root:
;;   python3 -m venv .venv
;;
;;; Code:

(use-package pyvenv
  :ensure t
  :config
  (pyvenv-tracking-mode 1))

(provide 'backend__pyvenv)
;;; backend__pyvenv.el ends here
