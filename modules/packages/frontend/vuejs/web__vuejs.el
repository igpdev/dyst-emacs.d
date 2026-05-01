;;; web__vuejs.el --- Vue.js support with web-mode -*- lexical-binding: t; -*-

;; -*- lexical-binding: t; -*-

;;; Commentary:
;; Provides syntax highlighting, indentation, and file detection
;; for Vue.js single‑file components (.vue) using web-mode.
;; LSP features (completion, diagnostics, go‑to‑definition) are
;; handled separately by lsp_server__vue.el.

;;; Code:

(require 'web-mode)

;; Associate .vue files with web-mode
(add-to-list 'auto-mode-alist '("\\.vue\\'" . web-mode))

;; Vue‑specific web-mode settings
(defun my/vue-web-mode-hook ()
  "Configure web-mode for Vue.js files."
  (when (and buffer-file-name
             (string-match-p "\\.vue\\'" buffer-file-name))
    ;; Set content type to "vue" for proper highlighting
    (web-mode-set-content-type "vue")

    ;; Indentation (common for Vue projects)
    (setq-local web-mode-markup-indent-offset 2
                web-mode-code-indent-offset 2
                web-mode-css-indent-offset 2)

    ;; Optional: disable background highlighting on script/style blocks
    (setq-local web-mode-enable-part-face nil
                web-mode-enable-block-face nil)

    ;; Enable CSS colorization inside <style> blocks
    (setq-local web-mode-enable-css-colorization t)

    ;; Enable comment interpolation (/* */ in CSS, // in JS)
    (setq-local web-mode-enable-comment-interpolation t)))

(add-hook 'web-mode-hook #'my/vue-web-mode-hook)

(provide 'web__vuejs)
;;; web__vuejs.el ends here
