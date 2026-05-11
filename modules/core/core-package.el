;;; core-package.el --- Package system configuration -*- lexical-binding: t; -*-

;;; Commentary:
;; This file sets up the Emacs package system, including:
;; - Disabling automatic package startup
;; - Package signature verification
;; - Package archives (MELPA, GNU ELPA, etc.)
;; Keeping package configuration in a core module ensures
;; a clean and modular init.el.

;;; Code:

(require 'package)

;; Disable automatic package loading at startup
(setq package-enable-at-startup nil
      package-check-signature nil)

;; Add package archives
(setq package-archives
      '(("melpa" . "https://melpa.org/packages/")
        ("gnu"   . "https://elpa.gnu.org/packages/")
	("nongnu" . "https://elpa.nongnu.org/nongnu/")))

;; Refresh package contents if empty
(unless package-archive-contents
  (package-refresh-contents))

;; Bootstrap use-package for declarative package management
(unless (package-installed-p 'use-package)
  (package-install 'use-package))
(require 'use-package)
(setq use-package-always-ensure t)

(provide 'core-package)

;;; core-package.el ends here
