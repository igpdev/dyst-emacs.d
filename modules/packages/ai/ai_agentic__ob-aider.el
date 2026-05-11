;;; ai_agentic__ob-aider.el --- Org-babel integration for aider -*- lexical-binding: t -*-

;;; Commentary:
;; AI development module providing org-babel integration for aider.
;;
;; This module enables the use of aider code blocks within Org mode documents,
;; allowing you to execute AI-assisted coding tasks directly from your org files.
;;
;; Features:
;; - Execute aider commands in org-babel source blocks
;; - Seamless integration with org-mode workflow
;; - Support for literate programming with AI assistance
;; - Run AI coding tasks inline with documentation
;;
;; Usage:
;; After loading this module, you can use aider blocks in your org files:
;;
;; #+begin_src aider
;; Your aider prompt here
;; #+end_src
;;
;; Press C-c C-c on the block to execute the aider command.
;;
;; Index:
;; ::package         - Load and configure ob-aider
;; ::babel-setup     - Configure org-babel to recognize aider blocks
;;
;; Tags:
;; AI, agentic, aider, org-babel, org-mode, literate-programming, Emacs

;;; Code:

(require 'org)

(declare-function vterm-send-string "vterm")
(declare-function vterm-send-return "vterm")

;; ::package
(use-package ob-aider
  :disabled t
  :ensure t
  :defer t)

;; ::babel-setup
(with-eval-after-load 'org
  (org-babel-do-load-languages
   'org-babel-load-languages
   (append org-babel-load-languages
           '((aider . t)))))

(provide 'ai_agentic__ob-aider)
;;; ai_agentic__ob-aider.el ends here
