;;; terminal__vterm.el --- vterm terminal emulator configuration -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for vterm, a full-featured terminal emulator for Emacs.
;;
;; Prerequisites (system packages):
;; - cmake, build-essential, libtool, libvterm-dev
;;   Install on Debian/Ubuntu: $ sudo apt install cmake build-essential libtool libvterm-dev
;;
;; Features:
;; - Prevents vterm from stealing C-SPC (useful if you use it as a leader key)
;; - Global keybinding for standard vterm
;; - Open vterm in a right-side sidebar (0.3 width)
;; - Open or focus vterm in a small bottom split under main window

;;; Code:
(use-package vterm
  :ensure t
  :config
  ;; Make sure vterm doesn't steal C-SPC (leader key)
  (define-key vterm-mode-map (kbd "C-SPC") nil)

  ;; Global keybinding to open standard vterm buffer
  (global-set-key (kbd "C-x c v") 'vterm)

  ;; Sidebar vterm function
  (defun my/vterm-sidebar ()
    "Open vterm in a right-side split with 0.3 width."
    (interactive)
    (let ((vterm-buffer (generate-new-buffer "*vterm*")))
      (display-buffer
       vterm-buffer
       '((display-buffer-in-side-window)
         (side . right)
         (window-width . 0.3)))
      (with-current-buffer vterm-buffer
        (when (fboundp 'vterm-mode)
          (vterm-mode)))
      (select-window (get-buffer-window vterm-buffer))))

  ;; Keybinding for sidebar vterm
  (global-set-key (kbd "C-x c t") 'my/vterm-sidebar)

  ;; Bottom vterm function
  (defun my/vterm-bottom ()
    "Open or focus a vterm in a small bottom split.
Respects existing sidebars."
    (interactive)
    (let* ((vterm-buffer-name "*vterm*")
           (vterm-buffer (get-buffer vterm-buffer-name)))
      (unless vterm-buffer
        (setq vterm-buffer (generate-new-buffer vterm-buffer-name))
        (with-current-buffer vterm-buffer
          (when (fboundp 'vterm-mode)
            (vterm-mode))))
      (let ((vterm-window (get-buffer-window vterm-buffer)))
        (if vterm-window
            (select-window vterm-window)
          (let ((new-window (split-window
                             (selected-window)
                             (floor (* 0.8 (window-total-height)))
                             'below)))
            (set-window-buffer new-window vterm-buffer)
            (select-window new-window))))))

  ;; Keybinding for bottom vterm
  (global-set-key (kbd "C-x c b") 'my/vterm-bottom))

(provide 'terminal__vterm)
;;; terminal__vterm.el ends here
