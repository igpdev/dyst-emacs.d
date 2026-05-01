;;; time-management__pomodoro.el --- Pomodoro timer configuration  -*- lexical-binding: t; -*-

;;; Commentary:

;; Configuration for pomodoro.el package, providing pomodoro timer
;; functionality with mode line integration.
;; Installation: github.com/baudtack/pomodoro.el

;;; Code:

(declare-function pomodoro-add-to-mode-line "pomodoro")

(use-package pomodoro
  :ensure t
  :config
  (pomodoro-add-to-mode-line))

(provide 'time-management__pomodoro)
;;; time-management__pomodoro.el ends here
