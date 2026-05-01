;;; ai_llm__gptel.el --- GPT/LLM chat interface setup -*- lexical-binding: t -*-

;;; Commentary:
;; AI development module providing a GPT/LLM chat interface in Emacs via gptel.
;;
;; Features:
;; - Supports multiple backends: Ollama (local) and Groq (API-based)
;; - Full-window display for chat buffers
;; - Auto-disable hl-line in chat buffers for clarity
;; - Easy keybindings to start chat, send, or rewrite text
;; - Defaults to org-mode for buffer context
;;
;; Index:
;; ::backends       - Configure Ollama and Groq backends
;; ::display        - Full-window buffer display
;; ::hl-line        - Disable hl-line-mode in chat buffers
;; ::commands       - Start or switch to chat buffer
;; ::keybindings    - Custom keybindings for chat operations
;;
;; Tags:
;; AI, LLM, GPT, Chat, Emacs, Ollama, Groq, live-coding

;;; Code:

;; ::backends
(defvar ai/gptel-ollama-backend nil
  "Local Ollama backend for gptel.")
(defvar ai/gptel-groq-backend nil
  "Remote Groq backend for gptel.")

;; ::hl-line
(defun my/setup-ollama-buffer ()
  "Setup *Ollama* buffer to disable `hl-line-mode' permanently."
  (when (string= (buffer-name) "*Ollama*")
    (setq-local global-hl-line-mode nil)
    (hl-line-mode -1)
    (add-hook 'after-change-major-mode-hook
              (lambda ()
                (when (string= (buffer-name) "*Ollama*")
                  (hl-line-mode -1)))
              nil t)))

(use-package gptel
  :ensure t
  :defer t
  :hook (gptel-mode . visual-line-mode)
  :config

  ;; === Local Ollama backend
  (setq ai/gptel-ollama-backend
        (gptel-make-ollama "Ollama"
                           :host "localhost:11434"
                           :stream t
                           :models '("deepseek-r1:"
                                     "deepseek-r1:8b"
                                     "deepseek-r1:14b"
                                     "deepseek-coder:6.7b"
                                     "deepseek-coder-v2:16b-lite-instruct-q5_0"
                                     "llama2"
                                     "codellama"
                                     "mistral"
                                     "codegemma"
                                     "openchat"
                                     "gemma"
                                     "qwen2.5-coder:7b-instruct-q4_K_M"
                                     "starcoder2")))

  (setq-default gptel-backend ai/gptel-ollama-backend)
  (setq gptel-model 'qwen2.5-coder:7b-instruct-q4_K_M)

  ;; === Groq backend (optional)
  (setq ai/gptel-groq-backend
        (gptel-make-openai "Groq"
                           :host "api.groq.com"
                           :endpoint "/openai/v1/chat/completions"
                           :stream t
                           :key "" ;; your grok api key
                           :models '(llama-3.1-70b-versatile
                                     llama-3.1-8b-instant
                                     llama3-70b-8192
                                     llama3-8b-8192
                                     mixtral-8x7b-32768
                                     gemma-7b-it)))

  ;;(setq-default gptel-backend ai/gptel-groq-backend)
  ;;(setq gptel-model 'llama3-70b-8192)

  (setq gptel-default-mode 'org-mode)

  ;; ::display
  (defun my/gptel-display-full-window (buffer _alist)
    "Display BUFFER and make it occupy the whole frame."
    (let ((win (get-buffer-window buffer t)))
      (unless win
        (setq win (selected-window))
        (with-selected-window win
          (delete-other-windows)
          (set-window-buffer win buffer)))
      win))

  (add-to-list 'display-buffer-alist
               '("\\*Ollama\\*" . ((my/gptel-display-full-window))))

  ;; Setup hl-line hook
  (add-hook 'buffer-list-update-hook #'my/setup-ollama-buffer)

  ;; ::commands
  (defun my/gptel-ollama ()
    "Start or switch to *Ollama* buffer and run gptel without prompting."
    (interactive)
    (let ((buffer (get-buffer-create "*Ollama*")))
      (pop-to-buffer buffer)
      (unless (derived-mode-p 'org-mode)
        (org-mode))
      (unless gptel-mode
        (gptel-mode))
      (setq-local gptel-backend ai/gptel-ollama-backend)
      (setq-local gptel-model 'deepseek-coder:6.7b)))

  ;; ::keybindings
  :bind (("C-c C-g c" . my/gptel-ollama)
         ("C-c C-g s" . gptel-send)
         ("C-c C-g r" . gptel-rewrite-and-replace)))

(add-hook 'gptel-post-stream-hook 'gptel-auto-scroll)
(add-hook 'gptel-post-response-functions 'gptel-end-of-response)

(provide 'ai_llm__gptel)
;;; ai_llm__gptel.el ends here
