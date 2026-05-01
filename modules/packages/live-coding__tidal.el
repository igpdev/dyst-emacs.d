;;; live-coding__tidal.el --- TidalCycles live coding setup -*- lexical-binding: t -*-

;;; Commentary:
;; TidalCycles live coding environment for Emacs.
;;
;; This module sets up TidalCycles with Haskell mode.
;; It is intended for live coding music performances or practice sessions.
;;
;; Notes:
;; - Prerequisites for Ubuntu are documented at https://github.com/cleary/ansible-tidalcycles
;; - Make sure `~/.local/share/ansible-tidalcycles` exists and contains Tidal files.
;; - This setup is for live coding, not for general Haskell development.

;;; Code:

;; Add local path for TidalCycles
(add-to-list 'load-path "~/.local/share/ansible-tidalcycles")

;; Haskell support
(use-package haskell-mode
  :ensure t)

;; TidalCycles
(use-package tidal
  :ensure t)

(provide 'live-coding__tidal)
;;; live-coding__tidal.el ends here
