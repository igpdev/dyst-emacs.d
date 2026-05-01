;;; nexus-forge-theme.el --- A dark industrial theme with strong, appealing colors
(deftheme nexus-forge
  "A dark industrial theme with strong cyan, steel, and electric colors.")
(custom-theme-set-faces
 'nexus-forge

 ;; Basic faces
 '(default ((t (:background "#0f1419" :foreground "#e6e6e6"))))
 '(cursor ((t (:background "#00d4ff"))))
 '(region ((t (:background "#1e3a5f"))))
 '(highlight ((t (:background "#2a3441"))))
 '(hl-line ((t (:background "#1a242f"))))
 '(fringe ((t (:background "#0f1419" :foreground "#7a8591"))))

 ;; Font lock faces
 '(font-lock-builtin-face ((t (:foreground "#00d4ff" :weight bold))))
 '(font-lock-comment-face ((t (:foreground "#5c6b7a" :slant italic))))
 '(font-lock-constant-face ((t (:foreground "#ff6b35"))))
 '(font-lock-function-name-face ((t (:foreground "#40e0d0" :weight bold))))
 '(font-lock-keyword-face ((t (:foreground "#ff4757" :weight bold))))
 '(font-lock-string-face ((t (:foreground "#7bed9f"))))
 '(font-lock-type-face ((t (:foreground "#70a1ff"))))
 '(font-lock-variable-name-face ((t (:foreground "#dfe4ea"))))
 '(font-lock-warning-face ((t (:foreground "#ff3838" :weight bold))))

 ;; Mode line
 '(mode-line ((t (:background "#1e2831" :foreground "#e6e6e6" :box (:line-width 1 :color "#00d4ff")))))
 '(mode-line-inactive ((t (:background "#0f1419" :foreground "#7a8591"))))
 '(mode-line-buffer-id ((t (:foreground "#00d4ff" :weight bold))))

 ;; Minibuffer
 '(minibuffer-prompt ((t (:foreground "#40e0d0" :weight bold))))

 ;; Search
 '(isearch ((t (:background "#ff6b35" :foreground "#0f1419" :weight bold))))
 '(lazy-highlight ((t (:background "#2a3441" :foreground "#ff6b35"))))

 ;; Line numbers
 '(line-number ((t (:foreground "#5c6b7a" :background "#0f1419"))))
 '(line-number-current-line ((t (:foreground "#00d4ff" :background "#1a242f" :weight bold))))

 ;; Parentheses matching
 '(show-paren-match ((t (:background "#1e3a5f" :foreground "#00d4ff" :weight bold))))
 '(show-paren-mismatch ((t (:background "#ff4757" :foreground "#ffffff" :weight bold))))

 ;; Org mode
 '(org-level-1 ((t (:foreground "#00d4ff" :weight bold :height 1.3))))
 '(org-level-2 ((t (:foreground "#40e0d0" :weight bold :height 1.2))))
 '(org-level-3 ((t (:foreground "#70a1ff" :weight bold :height 1.1))))
 '(org-level-4 ((t (:foreground "#7bed9f" :weight bold))))
 '(org-link ((t (:foreground "#ff6b35" :underline t))))

 ;; Dired
 '(dired-directory ((t (:foreground "#00d4ff" :weight bold))))
 '(dired-symlink ((t (:foreground "#40e0d0"))))
 '(dired-executable ((t (:foreground "#7bed9f" :weight bold)))))

(provide-theme 'nexus-forge)
;;; nexus-forge-theme.el ends here
