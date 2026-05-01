;;; ui__minimap.el --- Minimap configuration -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for the minimap side window.
;; Automatically installs from GNU ELPA if not present.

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

;; Silence byte-compiler warnings for minimap variables
(defvar minimap-window-location)
(defvar minimap-minimum-width)

;; Install minimap from GNU ELPA
(use-package minimap
  :ensure t
  :commands minimap-mode
  :config
  (setq minimap-window-location 'right
        minimap-minimum-width 10)
  ;; Keybinding
  (global-set-key (kbd "<f7>") #'minimap-mode))

(provide 'ui__minimap)
;;; ui__minimap.el ends here
