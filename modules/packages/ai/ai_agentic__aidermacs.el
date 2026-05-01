;;; ai_agentic__aidermacs.el --- Agentic assistant setup -*- lexical-binding: t -*-

;;; Commentary:
;; AI development module providing an agentic assistant interface in Emacs via aidermacs.
;;
;; Features:
;; - Vterm-based backend for interactive AI assistance
;; - Truncate lines in aidermacs buffers for better readability
;; - Easy keybindings to access transient menu
;; - Optional side-window display configuration
;; - AI sidebar layout integrating gptel and aidermacs
;;
;; Index:
;; ::buffer-setup    - Configure aidermacs buffer display
;; ::package         - Main aidermacs package configuration
;; ::ai-sidebar      - Multi-window AI environment with gptel integration
;;
;; Tags:
;; AI, agentic, assistant, aidermacs, Emacs

;;; Code:

;; ::buffer-setup
(defun my/aidermacs-buffer-setup ()
  "Enable `truncate-lines' in any *aidermacs:* buffer."
  (when (string-match-p "^\\*aidermacs:" (buffer-name))
    ;; Ensure visual line mode is off
    (when visual-line-mode
      (visual-line-mode -1))
    ;; Set truncate-lines buffer-locally
    (setq-local truncate-lines t)
    ;; Clear margins that might mess with wrapping
    (setq-local left-margin-width 0)
    (setq-local right-margin-width 0)
    ;; Ensure the window respects buffer-local settings
    (set-window-buffer (selected-window) (current-buffer))))

;; ::package
(use-package aidermacs
  :bind (("C-x a a" . aidermacs-transient-menu))
  ;;:config
  ;;(add-to-list 'display-buffer-alist
  ;;             '("^\\*aidermacs:.*\\*"
  ;;               (display-buffer-in-side-window)
  ;;               (side . right)
  ;;               (window-width . 0.3)
  ;;               (window-parameters . ((no-other-window . t)
  ;;                                     (no-delete-other-windows . t)))))
  :custom
  (aidermacs-backend 'vterm))

;; Apply on window and buffer changes
;;(add-hook 'window-configuration-change-hook #'my/aidermacs-buffer-setup)
;;(add-hook 'buffer-list-update-hook #'my/aidermacs-buffer-setup)

;; ::ai-sidebar
(defun open-gptel-buffer-in-window ()
  "Create or switch to *Ollama* buffer, set `org-mode' and enable `gptel-mode'."
  (let ((buf (get-buffer-create "*Ollama*")))
    (switch-to-buffer buf)
    (unless (derived-mode-p 'org-mode)
      (org-mode))
    (unless (derived-mode-p 'gptel-mode)
      (gptel-mode 1))))

(defun my/ai-sidebar ()
  "Set up AI environment with gptel and aidermacs in coordinated layout."
  (interactive)
  (delete-other-windows)
  ;; Save original display-buffer-alist
  (let ((original-display-buffer-alist display-buffer-alist))
    ;; Temporarily clear ALL display-buffer rules
    (setq display-buffer-alist nil)
    ;; Create window layout
    (let* ((main-window (selected-window))
           (sidebar-window (split-window main-window (floor (* 0.7 (window-width))) t))
           (bottom-sidebar-window (split-window sidebar-window nil nil)))
      ;; Setup GPTel
      (select-window sidebar-window)
      (open-gptel-buffer-in-window)
      ;; Override ALL buffer display functions temporarily
      (cl-letf (((symbol-function 'display-buffer)
                 (lambda (buffer-or-name &optional _action _frame)
                   (let ((buffer (get-buffer buffer-or-name)))
                     (cond
                      ;; Force aidermacs buffers to bottom-right
                      ((and buffer (string-match-p "^\\*aidermacs:" (buffer-name buffer)))
                       (set-window-buffer bottom-sidebar-window buffer)
                       bottom-sidebar-window)
                      ;; Everything else goes to current window
                      (t
                       (set-window-buffer (selected-window) buffer)
                       (selected-window))))))
                ((symbol-function 'pop-to-buffer)
                 (lambda (buffer &optional _action _norecord)
                   (let ((buffer (get-buffer buffer)))
                     (cond
                      ;; Force aidermacs buffers to bottom-right
                      ((and buffer (string-match-p "^\\*aidermacs:" (buffer-name buffer)))
                       (select-window bottom-sidebar-window)
                       (switch-to-buffer buffer))
                      ;; Everything else stays in current window
                      (t
                       (switch-to-buffer buffer))))))
                ((symbol-function 'switch-to-buffer-other-window)
                 (lambda (buffer &optional _norecord)
                   (let ((buffer (get-buffer buffer)))
                     (cond
                      ;; Force aidermacs buffers to bottom-right
                      ((and buffer (string-match-p "^\\*aidermacs:" (buffer-name buffer)))
                       (select-window bottom-sidebar-window)
                       (switch-to-buffer buffer))
                      ;; Everything else goes to current window
                      (t
                       (switch-to-buffer buffer)))))))
        ;; Now run aidermacs
        (select-window main-window)
        (call-interactively #'aidermacs-run))
      ;; Restore original display-buffer-alist
      (setq display-buffer-alist original-display-buffer-alist)
      ;; Return to main window
      (select-window main-window))))

(global-set-key (kbd "C-x c a") 'my/ai-sidebar)

(provide 'ai_agentic__aidermacs)
;;; ai_agentic__aidermacs.el ends here
