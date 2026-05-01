;;; emacs_infra__treesitter.el --- Tree-sitter syntax parsing -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for tree-sitter, a modern incremental parsing
;; library.  Configures language grammar sources for TypeScript,
;; TSX, JavaScript, HTML, CSS, JSON, Astro, and C#.  Also remaps
;; legacy major modes to their tree-sitter variants (e.g.
;; typescript-mode -> typescript-ts-mode).

;;; Code:

;; Silence byte-compiler warnings for treesitter variables
(defvar treesit-language-source-alist)
(defvar major-mode-remap-alist)

(when (treesit-available-p)
  (setq treesit-language-source-alist
        '((typescript "https://github.com/tree-sitter/tree-sitter-typescript" "master" "typescript/src")
          (tsx "https://github.com/tree-sitter/tree-sitter-typescript" "master" "tsx/src")
          (javascript "https://github.com/tree-sitter/tree-sitter-javascript")
          (html "https://github.com/tree-sitter/tree-sitter-html")
          (css "https://github.com/tree-sitter/tree-sitter-css")
          (json "https://github.com/tree-sitter/tree-sitter-json")
          (astro "https://github.com/virchau13/tree-sitter-astro")
          (c-sharp "https://github.com/tree-sitter/tree-sitter-c-sharp")))

  (setq major-mode-remap-alist
        '((typescript-mode . typescript-ts-mode)
          (tsx-mode . tsx-ts-mode)
          (js-mode . js-ts-mode)
          (javascript-mode . js-ts-mode)
          (csharp-mode . csharp-ts-mode))))

(provide 'emacs_infra__treesitter)
;;; emacs_infra__treesitter.el ends here
