;;; completion__ivy.el --- Ivy / Swiper / Counsel setup -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for the Ivy completion framework, Swiper search, and Counsel commands.
;; Sets up ivy-mode, keybindings for common commands, and enables virtual buffers.
;;
;; Note:
;; - Swiper is the enhanced incremental search tool.
;; - On Debian/Ubuntu, install Swiper dependencies if needed:
;;     https://github.com/abo-abo/swiper
;; - Keybindings are configured to replace standard commands with Ivy/Counsel alternatives.

;;; Code:
(use-package ivy
  :ensure t
  :diminish ivy-mode
  :init
  (ivy-mode 1)
  :custom
  (ivy-use-virtual-buffers t)
  (enable-recursive-minibuffers t)
  :bind
  (;; ivy-based enhanced search
   ("C-s" . swiper-isearch)
   ;; standard commands
   ("M-x" . counsel-M-x)
   ("C-x C-f" . counsel-find-file)
   ("M-y" . counsel-yank-pop)
   ("<f1> f" . counsel-describe-function)
   ("<f1> v" . counsel-describe-variable)
   ("<f1> l" . counsel-find-library)
   ("<f2> i" . counsel-info-lookup-symbol)
   ("<f2> u" . counsel-unicode-char)
   ("<f2> j" . counsel-set-variable)
   ("C-x b" . ivy-switch-buffer)
   ("C-c v" . ivy-push-view)
   ("C-c V" . ivy-pop-view)
   ;; shell and system tools
   ("C-c c" . counsel-compile)
   ("C-c g" . counsel-git)
   ("C-c j" . counsel-git-grep)
   ("C-c L" . counsel-git-log)
   ("C-c k" . counsel-rg)
   ("C-c m" . counsel-linux-app)
   ("C-c n" . counsel-fzf)
   ("C-x l" . counsel-locate)
   ("C-c J" . counsel-file-jump)
   ("C-S-o" . counsel-rhythmbox)
   ("C-c w" . counsel-wmctrl)
   ;; ivy resume / other commands
   ("C-c C-r" . ivy-resume)
   ("C-c b" . counsel-bookmark)
   ("C-c d" . counsel-descbinds)
   ("C-c o" . counsel-outline)
   ("C-c t" . counsel-load-theme)
   ("C-c F" . counsel-org-file)))
;;; completion__ivy.el ends here
