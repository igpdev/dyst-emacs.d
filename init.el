;;; init.el --- Main Emacs initialization file -*- lexical-binding: t; -*-
;;; Commentary:
;; Loads core, custom, and packages modules automatically from modules/ directory,
;; then loads the literate config from init-custom.org.
;;; Code:

;; ==== CORE MODULE
;; Essential startup tweaks that affect Emacs at the most fundamental level.
(let ((core-dir (file-truename
                 (expand-file-name "modules/core" user-emacs-directory))))
  (add-to-list 'load-path core-dir)
  (dolist (file (sort (directory-files core-dir t "^core-.*\\.el$") #'string<))
    (load file nil 'nomessage)))

;; ==== CUSTOM MODULE
;; User-defined or workflow-specific tweaks (package helpers, utilities, etc).
(let ((custom-dir
       (file-truename
        (expand-file-name "modules/custom" user-emacs-directory))))
  (add-to-list 'load-path custom-dir)
  (dolist (file (sort (directory-files custom-dir t "^[a-z].*\\.el$") #'string<))
    (load file nil 'nomessage)))

;; ==== PACKAGES MODULE
;; Additional package-related configuration loaded automatically at startup.
;; Files are loaded in alphabetical order to respect numeric prefixes (00-, 01-, etc.).
(defun my/collect-el-files (dir)
  "Return a sorted list of all .el files under DIR, recursively."
  (let (files)
    (dolist (entry (directory-files dir t))
      (let ((name (file-name-nondirectory entry)))
        (unless (member name '("." ".."))
          (cond
           ((file-directory-p entry)
            (setq files (append files (my/collect-el-files entry))))
           ((string-suffix-p ".el" entry)
            (push entry files))))))
    (sort files #'string<)))

(add-hook 'emacs-startup-hook
          (lambda ()
            (let ((dir (expand-file-name "modules/packages" user-emacs-directory)))
              (dolist (file (my/collect-el-files dir))
                (load file nil 'nomessage)))))

;; ==== CUSTOM FILE
;; Keep Customize settings out of init.el.
(setq custom-file
      (expand-file-name "custom.el" user-emacs-directory))
(when (file-exists-p custom-file)
  (load custom-file))
(provide 'init)
;;; init.el ends here
