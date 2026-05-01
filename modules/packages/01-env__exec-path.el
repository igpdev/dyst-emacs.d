;;; 01-env__exec-path.el --- Initialize PATH and exec-path from shell  -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for exec-path-from-shell, which copies the user's
;; $PATH and other environment variables from the login shell into Emacs.

;;; Code:

(use-package exec-path-from-shell
  :ensure t
  :config
  (setq exec-path-from-shell-arguments '("-l"))
  (setq exec-path-from-shell-shell-name "/bin/bash")
  (setq exec-path-from-shell-variables
        '("PATH" "MANPATH" "PYTHONPATH" "PYTHONHOME"
          "LANG" "LC_ALL" "EDITOR" "SHELL"))

  (exec-path-from-shell-initialize)

    (require '00-nvm-utils)
    (nvm-add-to-path)
  )

(provide '01-env__exec-path)
;;; 01-env__exec-path.el ends here
