;;; core-ui.el --- UI and usability tweaks -*- lexical-binding: t; -*-
;;; Commentary:
;; This module contains global Emacs tweaks related to UI and usability.
;;; Code:

;; ============================================================
;; Sections
;; ------------------------------------------------------------
;; ::startup       - startup screen, UI chrome, mode line
;; ::cursor        - cursor appearance and behavior
;; ::terminal      - ansi-term colors
;; ::transparency  - frame transparency (requires compositor)
;; ::font          - font family
;; ::display       -
;; ============================================================

;; ::startup
;;(setq inhibit-startup-screen t)
(setq custom-safe-themes t)
(menu-bar-mode -1)
(tool-bar-mode -1)
(toggle-scroll-bar -1)
(display-time-mode 1)

;; ::cursor
(setq blink-cursor-mode nil)
(add-hook 'after-init-hook
          (lambda ()
            (run-with-timer 8 nil #'set-cursor-color "cyan")))

(put 'dired-find-alternate-file 'disabled nil)

;; ::terminal
(defvar ansi-term-color-vector)
(with-eval-after-load 'term
  (setq ansi-term-color-vector
        [term term-color-black
              term-color-red
              term-color-green
              term-color-yellow
              term-color-blue
              term-color-magenta
              term-color-cyan
              term-color-white]))

;; ::transparency
;; Tested currently in Ubuntu 24.04 with awesomewm v4.3
;; Prerequisites (external, not managed by Emacs):
;;
;; - Window manager: awesomewm
;; - Compositor: picom
;;
;; Install picom:
;;   sudo apt install picom
;;
;; Example ~/.config/picom/picom.conf:
;; #### Example Start
;;   backend = "glx";
;;   vsync = true;
;;
;;   corner-radius = 8;
;;
;;   blur:
;;   {
;;     method = "dual_kawase";
;;     strength = 3;
;;     background = false;
;;   };
;;   opacity-rule = [
;;     "85:class_g = 'Emacs'"
;;   ];
;;
;;   blur-background-exclude = [
;;     "class_g != 'Emacs'",
;;     "window_type = 'dock'",
;;     "window_type = 'desktop'",
;;     "name *= 'Notification'",
;;     "class_g = 'Polybar'"
;;   ];
;;
;;   shadow = true;
;;   shadow-radius = 12;
;;   shadow-offset-x = -10;
;;   shadow-offset-y = -10;
;;   shadow-opacity = 0.5;
;; #### Example end
;;
;; Notes:
;; - Transparency is handled by the compositor.
;; - Emacs only sets the frame alpha value.
;; - This has no effect on macOS or Wayland without compositor support.
(set-frame-parameter nil 'alpha-background 88)
(add-to-list 'default-frame-alist '(alpha-background . 88))


;; ::fonts
;; Default font with semi-bold weight
(set-face-attribute 'default nil :weight 'semi-bold)
;; Alternative font configurations (commented out)
;; Inconsolata:
;; (set-face-attribute 'default nil
;;                     :family "Inconsolata"
;;                     :weight 'bold)
;; Monaco:
;; (set-face-attribute 'default nil :family "monaco" :weight 'bold)
;; (set-frame-font "monaco" :bold t)

;; ::display
(set-default 'truncate-lines t)
(add-hook 'prog-mode-hook #'hl-line-mode)

(provide 'core-ui)
;;; core-ui.el ends here
