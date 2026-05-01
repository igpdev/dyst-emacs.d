;;; lsp_csharp.el --- C# LSP configuration -*- lexical-binding: t; -*-

;;; Commentary:
;; Activates lsp-mode for .cs files using the C# language server (csharp-ls).
;; Requires `csharp-ls` installed separately (dotnet tool install -g csharp-ls).
;; Also ensures csharp-ts-mode or csharp-mode is used for .cs files.
;; Supports modern .NET Core / .NET 5+ projects.

;;; Code:

;; Silence byte‑compiler: declare variables from lsp-mode
(defvar lsp-language-id-configuration)
(defvar lsp-csharp-ls-enable-project-system-discovery)

;; Use tree-sitter based mode for C# if available (Emacs 29+), fallback to csharp-mode
(if (fboundp 'csharp-ts-mode)
    (progn
      (add-to-list 'auto-mode-alist '("\\.cs\\'" . csharp-ts-mode))
      (add-hook 'csharp-ts-mode-hook #'lsp-deferred))
  (progn
    (require 'csharp-mode nil t)
    (when (fboundp 'csharp-mode)
      (add-to-list 'auto-mode-alist '("\\.cs\\'" . csharp-mode))
      (add-hook 'csharp-mode-hook #'lsp-deferred))))

;; Optional: if csharp-mode is not installed, you can still enable LSP with fundamental-mode
;; but it's better to ensure the mode is available via use-package.

;; Language ID mapping for C# so lsp-mode knows this is C#
(with-eval-after-load 'lsp-mode
  ;; Map both csharp-ts-mode and csharp-mode to "csharp" language ID
  (add-to-list 'lsp-language-id-configuration '(csharp-ts-mode . "csharp"))
  (add-to-list 'lsp-language-id-configuration '(csharp-mode . "csharp"))

  ;; Optional: Configure csharp-ls specific settings
  ;; (setq lsp-clients-csharp-ls-command '("csharp-ls"))
  ;; Enable automatic project system discovery (works with .sln and .csproj)
  (setq lsp-csharp-ls-enable-project-system-discovery t))

(provide 'lsp_csharp)
;;; lsp_csharp.el ends here
