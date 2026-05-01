;;; nexus-forge-dark-theme.el --- A dark industrial theme with pure black background
(deftheme nexus-forge-dark
  "A dark industrial theme with strong cyan, steel, and electric colors on pure black.")
(custom-theme-set-faces
 'nexus-forge-dark
 ;; Basic faces
 '(default ((t (:background "#000000" :foreground "#e6e6e6"))))
 '(cursor ((t (:background "#00d4ff"))))
 '(region ((t (:background "#1e3a5f"))))
 '(highlight ((t (:background "#2a3441"))))
 '(hl-line ((t (:background "#1a242f"))))
 '(fringe ((t (:background "#000000" :foreground "#7a8591"))))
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
 '(mode-line-inactive ((t (:background "#000000" :foreground "#7a8591"))))
 '(mode-line-buffer-id ((t (:foreground "#00d4ff" :weight bold))))
 ;; Minibuffer
 '(minibuffer-prompt ((t (:foreground "#40e0d0" :weight bold))))
 ;; Search
 '(isearch ((t (:background "#ff6b35" :foreground "#000000" :weight bold))))
 '(lazy-highlight ((t (:background "#2a3441" :foreground "#ff6b35"))))
 ;; Line numbers
 '(line-number ((t (:foreground "#5c6b7a" :background "#000000"))))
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
 '(dired-executable ((t (:foreground "#7bed9f" :weight bold))))

 ;; Web-mode (HTML/ERB)
 '(web-mode-html-tag-face ((t (:foreground "#ff4757" :weight bold))))
 '(web-mode-html-tag-bracket-face ((t (:foreground "#ff4757"))))
 '(web-mode-html-attr-name-face ((t (:foreground "#40e0d0"))))
 '(web-mode-html-attr-value-face ((t (:foreground "#7bed9f"))))
 '(web-mode-html-attr-equal-face ((t (:foreground "#e6e6e6"))))

 ;; ERB delimiters and blocks
 '(web-mode-block-delimiter-face ((t (:foreground "#ff6b35" :weight bold))))
 '(web-mode-block-control-face ((t (:foreground "#ff4757" :weight bold))))
 '(web-mode-block-face ((t (:background "#0a0a0a"))))
 '(web-mode-block-string-face ((t (:foreground "#7bed9f"))))
 '(web-mode-block-comment-face ((t (:foreground "#5c6b7a" :slant italic))))

 ;; Ruby code inside ERB blocks
 '(web-mode-variable-name-face ((t (:foreground "#dfe4ea"))))
 '(web-mode-function-call-face ((t (:foreground "#40e0d0" :weight bold))))
 '(web-mode-string-face ((t (:foreground "#7bed9f"))))
 '(web-mode-comment-face ((t (:foreground "#5c6b7a" :slant italic))))
 '(web-mode-constant-face ((t (:foreground "#ff6b35"))))
 '(web-mode-type-face ((t (:foreground "#70a1ff"))))
 '(web-mode-keyword-face ((t (:foreground "#ff4757" :weight bold))))
 '(web-mode-param-name-face ((t (:foreground "#dfe4ea"))))
 '(web-mode-symbol-face ((t (:foreground "#ff6b35"))))
 '(web-mode-builtin-face ((t (:foreground "#00d4ff" :weight bold))))

 ;; CSS in web-mode
 '(web-mode-css-selector-face ((t (:foreground "#00d4ff"))))
 '(web-mode-css-property-name-face ((t (:foreground "#40e0d0"))))
 '(web-mode-script-face ((t (:foreground "#dfe4ea"))))

 ;; ERB-mode specific
 '(erb-face ((t (:background "#0a0a0a"))))
 '(erb-delim-face ((t (:foreground "#ff6b35" :weight bold))))
 '(erb-exec-face ((t (:background "#0a0a0a"))))
 '(erb-exec-delim-face ((t (:foreground "#ff6b35" :weight bold))))
 '(erb-out-face ((t (:background "#0a0a0a"))))
 '(erb-out-delim-face ((t (:foreground "#ff6b35" :weight bold))))
 '(erb-comment-face ((t (:foreground "#5c6b7a" :slant italic))))
 '(erb-comment-delim-face ((t (:foreground "#5c6b7a"))))

 ;; Additional ERB/Ruby faces
 '(enh-ruby-string-delimiter-face ((t (:foreground "#7bed9f"))))
 '(enh-ruby-regexp-delimiter-face ((t (:foreground "#ff6b35"))))
 '(enh-ruby-op-face ((t (:foreground "#e6e6e6")))))

(provide-theme 'nexus-forge-dark)
;;; nexus-forge-dark-theme.el ends here
