;;; navigation__neotree.el --- File tree sidebar -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for the neotree package, with Projectile integration.

;;; Code:

(declare-function projectile-project-root "projectile")
(declare-function neo-global--window-exists-p "neotree")

(use-package neotree
  :ensure t
  :after (projectile all-the-icons)
  :custom
  (neo-autorefresh nil)
  (neo-theme (if (display-graphic-p) 'icons 'arrow))
  :bind
  ([f8] . neotree-toggle)
  ("C-x c n" . neotree-project-dir)
  :config
  (defun neotree-project-dir ()
    "Open NeoTree at the Projectile project root."
    (interactive)
    (let ((project-dir (projectile-project-root))
          (file-name (buffer-file-name)))
      (neotree-toggle)
      (if project-dir
          (when (neo-global--window-exists-p)
            (neotree-dir project-dir)
            (when file-name
              (neotree-find file-name)))
        (message "Could not find project root.")))))

(provide 'navigation__neotree)
;;; navigation__neotree.el ends here
