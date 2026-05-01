;;; editing__key-chord.el --- Key chord bindings for quick commands -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for key-chord, allowing binding two keys pressed in
;; quick succession to commands.  For example, you can bind "df" to
;; open Dired when typed quickly.

;;; Code:

(use-package key-chord
  :ensure t
  :config
  (key-chord-mode 1)
  ;;
  ;; Example keychord binding:
  ;; (key-chord-define-global "df" 'dired)  ;; Pressing "d" and "f" quickly opens dired
  )

(provide 'editing__key-chord)
;;; editing__key-chord.el ends here
