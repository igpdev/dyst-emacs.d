;;; completion__ivy-posframe.el --- Ivy Posframe integration (disabled) -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for ivy-posframe, which displays Ivy completion in a posframe.
;; Currently disabled.  Retains key settings for future use if enabled.
;; Requires Ivy to be loaded first.

;;; Code:
(use-package ivy-posframe
  :disabled t
  :ensure t
  :after ivy
  :init
  ;; Example display settings (choose one)
  (setq ivy-posframe-display-functions-alist '((t . ivy-posframe-display)))
  ;;(setq ivy-posframe-display-functions-alist '((t . ivy-posframe-display-at-frame-center)))
  ;;(setq ivy-posframe-display-functions-alist
  ;;'((t . ivy-posframe-display-at-window-center)))
  ;; Uncomment below to customize the fringes
  (setq ivy-posframe-parameters
        '((left-fringe . 8)
          (right-fringe . 8)))
  :config
  (ivy-posframe-mode 1))

(provide 'completion__ivy-posframe)
;;; completion__ivy-posframe.el ends here
