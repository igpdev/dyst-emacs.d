;;; ai_agentic__agent-shell.el --- Agent Shell + Qwen integration -*- lexical-binding: t -*-

;;; Commentary:
;; Agent shell
;; Tags:
;; AI, agentic, agent-shell, qwen, Emacs

;;; Code:

;; Declare variables from agent-shell to silence byte-compiler warnings.
;; These are defined in agent-shell at runtime.

;; ::package
(use-package agent-shell
  :ensure t
  :defer t
  )

(provide 'ai_agentic__agent-shell)
;;; ai_agentic__agent-shell.el ends here
