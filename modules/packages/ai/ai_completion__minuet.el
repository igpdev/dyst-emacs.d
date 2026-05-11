;;; ai_completion__minuet.el --- AI code completion setup -*- lexical-binding: t -*-

;;; Commentary:
;; AI development module providing code completion in Emacs via minuet.
;;
;; Features:
;; - Fast and lightweight local models via Ollama
;; - Auto-suggestion mode for programming buffers
;; - Inline overlay and minibuffer completion options
;; - Configurable provider and model selection
;; - Automatic disable in *scratch* buffer
;;
;; Recommended Models (must be fast and lightweight):
;; 1. qwen2.5-coder:3b
;; 2. qwen2.5-coder:1.5b
;; 3. deepseek-coder:6.7b
;; 4. starcoder2:3b
;; 5. codegemma:2b-code-v1.1-q5_1
;;
;; Tags:
;; AI, completion, code, minuet, Ollama, Emacs

;;; Code:

(declare-function minuet-set-optional-options "minuet")

(defvar my/minuet-disable-once nil
  "Flag to prevent recursion when disabling `minuet-auto-suggestion-mode'.")

(use-package minuet
  :disabled
  :bind
  (("M-y" . #'minuet-complete-with-minibuffer)
   ("M-i" . #'minuet-show-suggestion)
   ("C-c m" . #'minuet-configure-provider)
   :map minuet-active-mode-map
   ("M-p" . #'minuet-previous-suggestion)
   ("M-n" . #'minuet-next-suggestion)
   ("M-A" . #'minuet-accept-suggestion)
   ("C-M-a" . #'minuet-accept-suggestion-line)
   ("M-e" . #'minuet-dismiss-suggestion))
  :init
  (add-hook 'prog-mode-hook #'minuet-auto-suggestion-mode)
  :config
  (setq minuet-provider 'openai-fim-compatible)
  (setq minuet-n-completions 1)
  (setq minuet-context-window 512)
  (plist-put minuet-openai-fim-compatible-options :end-point "http://localhost:11434/v1/completions")
  (plist-put minuet-openai-fim-compatible-options :name "Ollama")
  (plist-put minuet-openai-fim-compatible-options :api-key "TERM")
  (plist-put minuet-openai-fim-compatible-options :model "qwen2.5-coder:3b")
  ;;(plist-put minuet-openai-fim-compatible-options :model "qwen2.5-coder:1.5b")
  ;;(plist-put minuet-openai-fim-compatible-options :model "codegemma:2b-code-v1.1-q5_1")
  (with-eval-after-load 'minuet
    (minuet-set-optional-options minuet-openai-fim-compatible-options :max_tokens 64)))

;; Disable minuet in *scratch* buffer
(add-hook 'minuet-auto-suggestion-mode-hook
          (lambda ()
            (when (and (string-equal (buffer-name) "*scratch*")
                       (not my/minuet-disable-once))
              (setq my/minuet-disable-once t)
              (minuet-auto-suggestion-mode -1)
              (setq my/minuet-disable-once nil))))

(provide 'ai_completion__minuet)
;;; ai_completion__minuet.el ends here
