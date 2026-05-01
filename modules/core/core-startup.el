;;; core-startup.el --- Startup configuration tweaks -*- lexical-binding: t; -*-

;;; Commentary:
;; This file contains startup-related configuration for Emacs,
;; including settings that affect native compilation behavior.

;;; Code:

(when (boundp 'native-comp-async-report-warnings-errors)
  (setq native-comp-async-report-warnings-errors nil))

(provide 'core-startup)

;;; core-startup.el ends here
