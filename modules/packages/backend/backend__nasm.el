;;; backend__nasm.el --- Assembly (NASM) mode configuration -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for NASM assembly language support.
;; Provides nasm-mode for .asm files and sets up compile command.

;;; Code:

(use-package nasm-mode
  :ensure t
  :mode "\\.asm\\'")

(add-hook 'asm-mode-hook
          (lambda ()
            (setq tab-width 8
                  indent-tabs-mode t)))

(setq compile-command
      "nasm -f elf64 program.asm && ld -o program program.o && ./program")

(provide 'backend__nasm)
;;; backend__nasm.el ends here
