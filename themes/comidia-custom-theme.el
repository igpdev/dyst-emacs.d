;;; comidia-custom-theme.el --- A dark theme inspired by Comidia for Emacs 30

(deftheme comidia-custom
  "A dark theme with warm colors inspired by Comidia - custom version.")

(custom-theme-set-faces
 'comidia-custom
 
 ;; Basic faces
 '(default ((t (:background "#1a1a1a" :foreground "#e8e8e8"))))
 '(cursor ((t (:background "#e8e8e8"))))
 '(region ((t (:background "#4a4a4a"))))
 '(highlight ((t (:background "#3a3a3a"))))
 '(hl-line ((t (:background "#2a2a2a"))))
 '(fringe ((t (:background "#1a1a1a" :foreground "#c0c0c0"))))
 
 ;; Font lock faces
 '(font-lock-builtin-face ((t (:foreground "#22b8cf"))))
 '(font-lock-comment-face ((t (:foreground "#7c7c7c" :slant italic))))
 '(font-lock-constant-face ((t (:foreground "#ffd43b"))))
 '(font-lock-function-name-face ((t (:foreground "#74c0fc" :weight bold))))
 '(font-lock-keyword-face ((t (:foreground "#ff7c7c" :weight bold))))
 '(font-lock-string-face ((t (:foreground "#98d982"))))
 '(font-lock-type-face ((t (:foreground "#da77f2"))))
 '(font-lock-variable-name-face ((t (:foreground "#e8e8e8"))))
 
 ;; Mode line - simple, no box properties
 '(mode-line ((t (:background "#2d2d2d" :foreground "#e8e8e8"))))
 '(mode-line-inactive ((t (:background "#1a1a1a" :foreground "#c0c0c0"))))
 '(mode-line-buffer-id ((t (:foreground "#74c0fc" :weight bold))))
 
 ;; Minibuffer
 '(minibuffer-prompt ((t (:foreground "#74c0fc" :weight bold))))
 
 ;; Search
 '(isearch ((t (:background "#ffd43b" :foreground "#1a1a1a" :weight bold))))
 '(lazy-highlight ((t (:background "#3a3a3a" :foreground "#ffd43b")))))

(provide-theme 'comidia-custom)

;;; comidia-custom-theme.el ends here
