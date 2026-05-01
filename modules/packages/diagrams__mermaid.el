;;; diagrams__mermaid.el --- Mermaid diagram support for Org Babel  -*- lexical-binding: t; -*-

;;; Commentary:

;; Configuration for Mermaid diagram rendering in Org Babel blocks.
;; Requires mmdc (Mermaid CLI) and Chrome/Chromium for rendering.
;; Automatically installs required packages if missing.
;;
;; If mmdc does not install, install it manually:
;; npm install -g @mermaid-js/mermaid-cli
;;
;; Node.js binary directory is provided by 00-nvm-utils.el and 01-env__exec-path.el.

;;; Code:

;; Ensure package.el is initialized and archives are available
(require 'package)
(unless package-archive-contents
  (package-refresh-contents))

;; Install use-package if not already installed
(unless (package-installed-p 'use-package)
  (package-install 'use-package))

;; Configure use-package to ensure packages are installed
(require 'use-package)
(setq use-package-always-ensure t)

;; Silence byte-compiler warnings for ob-mermaid variables
(defvar ob-mermaid-cli-path)
(defvar ob-mermaid-cli-args)

;; Install and configure ob-mermaid
(use-package ob-mermaid
  :ensure t
  :config
  ;; Set Mermaid CLI path and arguments
  (setq ob-mermaid-cli-path "mmdc")
  (setq ob-mermaid-cli-args '("--puppeteerConfigFile" "/home/work/.config/puppeteer-config.json"))
  ;; Set environment variables for Puppeteer/Chrome
  (setenv "PUPPETEER_EXECUTABLE_PATH" "/usr/bin/google-chrome")
  )

;; Enable Mermaid and Scheme support in Org Babel
(use-package org
  :config
  (org-babel-do-load-languages
   'org-babel-load-languages
   '((mermaid . t)
     (scheme . t))))

;; Refresh inline images after Babel execution
(add-hook 'org-babel-after-execute-hook 'org-redisplay-inline-images)

(provide 'diagrams__mermaid)
;;; diagrams__mermaid.el ends here
