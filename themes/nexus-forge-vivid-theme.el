;;; nexus-forge-vivid-theme.el --- A vivid industrial theme with intense saturated colors on pure black -*- lexical-binding: t -*-
(deftheme nexus-forge-vivid
  "A vivid industrial theme with highly saturated, intense colors for maximum contrast on pure black.")
(custom-theme-set-faces
 'nexus-forge-vivid
 ;; Basic faces
 '(default ((t (:background "#000000" :foreground "#ffffff"))))
 '(cursor ((t (:background "#00ffff"))))
 '(region ((t (:background "#004455"))))
 '(highlight ((t (:background "#003366"))))
 '(hl-line ((t (:background "#001a33"))))
 '(fringe ((t (:background "#000000" :foreground "#8899aa"))))
 ;; Font lock faces
 '(font-lock-builtin-face ((t (:foreground "#00ffff" :weight bold))))
 '(font-lock-comment-face ((t (:foreground "#6688aa" :slant italic))))
 '(font-lock-constant-face ((t (:foreground "#00ddff"))))
 '(font-lock-function-name-face ((t (:foreground "#00ffaa" :weight bold))))
 '(font-lock-keyword-face ((t (:foreground "#ff0033" :weight bold))))
 '(font-lock-string-face ((t (:foreground "#00ff66"))))
 '(font-lock-type-face ((t (:foreground "#0099ff"))))
 '(font-lock-variable-name-face ((t (:foreground "#ffaa00"))))
 '(font-lock-warning-face ((t (:foreground "#ff0000" :weight bold))))
 ;; Mode line
 '(mode-line ((t (:background "#0d1117" :foreground "#ffffff" :box (:line-width 1 :color "#00ffff")))))
 '(mode-line-inactive ((t (:background "#000000" :foreground "#8899aa"))))
 '(mode-line-buffer-id ((t (:foreground "#00ffff" :weight bold))))
 ;; Minibuffer
 '(minibuffer-prompt ((t (:foreground "#00ffaa" :weight bold))))
 ;; Search
 '(isearch ((t (:background "#00ddff" :foreground "#000000" :weight bold))))
 '(lazy-highlight ((t (:background "#003366" :foreground "#00ddff"))))
 ;; Line numbers
 '(line-number ((t (:foreground "#6688aa" :background "#000000"))))
 '(line-number-current-line ((t (:foreground "#00ffff" :background "#001a33" :weight bold))))
 ;; Parentheses matching
 '(show-paren-match ((t (:background "#0066ff" :foreground "#00ffff" :weight bold))))
 '(show-paren-mismatch ((t (:background "#ff0033" :foreground "#ffffff" :weight bold))))
 ;; Org mode
 '(org-level-1 ((t (:foreground "#00ffff" :weight bold :height 1.3))))
 '(org-level-2 ((t (:foreground "#00ffaa" :weight bold :height 1.2))))
 '(org-level-3 ((t (:foreground "#0099ff" :weight bold :height 1.1))))
 '(org-level-4 ((t (:foreground "#00ff66" :weight bold))))
 '(org-link ((t (:foreground "#00ddff" :underline t))))
 ;; Dired
 '(dired-directory ((t (:foreground "#00ffff" :weight bold))))
 '(dired-symlink ((t (:foreground "#00ffaa"))))
 '(dired-executable ((t (:foreground "#00ff66" :weight bold))))

 ;; Web-mode (HTML/ERB)
 '(web-mode-html-tag-face ((t (:foreground "#ff0033" :weight bold))))
 '(web-mode-html-tag-bracket-face ((t (:foreground "#ff0033"))))
 '(web-mode-html-attr-name-face ((t (:foreground "#00ffaa"))))
 '(web-mode-html-attr-value-face ((t (:foreground "#00ff66"))))
 '(web-mode-html-attr-equal-face ((t (:foreground "#ffffff"))))

 ;; ERB delimiters and blocks
 '(web-mode-block-delimiter-face ((t (:foreground "#00ddff" :weight bold))))
 '(web-mode-block-control-face ((t (:foreground "#ff0033" :weight bold))))
 '(web-mode-block-face ((t (:background "#0a0a0a"))))
 '(web-mode-block-string-face ((t (:foreground "#00ff66"))))
 '(web-mode-block-comment-face ((t (:foreground "#6688aa" :slant italic))))

 ;; Ruby code inside ERB blocks
 '(web-mode-variable-name-face ((t (:foreground "#ffaa00"))))
 '(web-mode-function-call-face ((t (:foreground "#00ffaa" :weight bold))))
 '(web-mode-string-face ((t (:foreground "#00ff66"))))
 '(web-mode-comment-face ((t (:foreground "#6688aa" :slant italic))))
 '(web-mode-constant-face ((t (:foreground "#00ddff"))))
 '(web-mode-type-face ((t (:foreground "#0099ff"))))
 '(web-mode-keyword-face ((t (:foreground "#ff0033" :weight bold))))
 '(web-mode-param-name-face ((t (:foreground "#ffaa00"))))
 '(web-mode-symbol-face ((t (:foreground "#00ddff"))))
 '(web-mode-builtin-face ((t (:foreground "#00ffff" :weight bold))))

 ;; CSS in web-mode
 '(web-mode-css-selector-face ((t (:foreground "#00ffff"))))
 '(web-mode-css-property-name-face ((t (:foreground "#00ffaa"))))
 '(web-mode-script-face ((t (:foreground "#ffffff"))))

 ;; ERB-mode specific
 '(erb-face ((t (:background "#0a0a0a"))))
 '(erb-delim-face ((t (:foreground "#00ddff" :weight bold))))
 '(erb-exec-face ((t (:background "#0a0a0a"))))
 '(erb-exec-delim-face ((t (:foreground "#00ddff" :weight bold))))
 '(erb-out-face ((t (:background "#0a0a0a"))))
 '(erb-out-delim-face ((t (:foreground "#00ddff" :weight bold))))
 '(erb-comment-face ((t (:foreground "#6688aa" :slant italic))))
 '(erb-comment-delim-face ((t (:foreground "#6688aa"))))

 ;; Additional ERB/Ruby faces
 '(enh-ruby-string-delimiter-face ((t (:foreground "#00ff66"))))
 '(enh-ruby-regexp-delimiter-face ((t (:foreground "#00ddff"))))
 '(enh-ruby-op-face ((t (:foreground "#ffffff")))))

(provide-theme 'nexus-forge-vivid)
;;; nexus-forge-vivid-theme.el ends here
