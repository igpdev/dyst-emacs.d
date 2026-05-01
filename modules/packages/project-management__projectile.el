;;; project-management__projectile.el --- Project interaction library -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration and workflow extensions for the projectile package.
;; Automatically installs required packages if missing.

;;; Code:

;; Ensure package.el is initialized and archives are available
(require 'package)
(unless package-archive-contents
  (package-refresh-contents))

;; Install use-package if not already installed
(unless (package-installed-p 'use-package)
  (package-install 'use-package))

;; Configure use-package to ensure packages are installed
(require 'use-package)
(setq use-package-always-ensure t)

;; Silence byte-compiler warnings for projectile functions
(declare-function projectile-relevant-known-projects "projectile")
(declare-function projectile-switch-project-by-name "projectile")

;; Define helper functions before use-package configuration
(defun my/projectile-short-name (project-root)
  "Return the last directory name from PROJECT-ROOT."
  (file-name-nondirectory (directory-file-name project-root)))

(defun my/projectile-switch-project-short-names ()
  "Switch to a Projectile project using short names.
Ensure projectile is loaded before accessing its functions."
  (interactive)
  ;; Ensure projectile is loaded (fixes first-time void-function error)
  (require 'projectile)
  (let* ((projects (projectile-relevant-known-projects))
         (short-names
          (mapcar (lambda (project)
                    (cons (file-name-nondirectory
                           (directory-file-name project))
                          project))
                  projects))
         (choices (mapcar #'car short-names))
         (choice (completing-read "Switch to project: " choices))
         (project (cdr (assoc choice short-names))))
    (when project
      (projectile-switch-project-by-name project))))

;; Install and configure projectile
(use-package projectile
  :ensure t
  :hook (after-init . projectile-mode)
  :custom
  (projectile-indexing-method 'native)
  (projectile-switch-project-action #'projectile-dired)
  (projectile-project-name-function #'my/projectile-short-name)
  (projectile-globally-ignored-directories
   '("node_modules"
     "__pycache__"
     "envjenkins"
     "envdjango"
     ".environment"
     ".git"))
  :bind-keymap
  ("C-c p" . projectile-command-map)
  :config
  (define-key projectile-command-map
              (kbd "p")
              #'my/projectile-switch-project-short-names))

;;; project-management__projectile.el ends here
