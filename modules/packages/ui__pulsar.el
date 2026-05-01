;;; ui__pulsar.el --- Subtle window pulse feedback -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for winpulse, a package that briefly pulses windows
;; to provide visual feedback when switching or performing actions.
;; Enables winpulse globally.

;;; Code:
(use-package winpulse
  :vc (:url "https://github.com/xenodium/winpulse"
       :rev :newest)
  :demand t
  :config
  ;; Silence byte-compiler warning about winpulse-mode not being defined at load time
  (declare-function winpulse-mode "winpulse")
  (winpulse-mode +1))

(provide 'ui__pulsar)
;;; ui__pulsar.el ends here
