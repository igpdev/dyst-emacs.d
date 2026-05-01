;;; web__react-native.el --- React Native development support -*- lexical-binding: t; -*-

;;; Commentary:
;; Configuration for React Native development, including NPM script
;; runner functionality for common React Native commands (start,
;; android, ios, web, lint).

;;; Code:

(require 'project)

(defun my/npm-run-script ()
  "Prompt for an npm script to run via compile command.
Offers common React Native scripts: start, android, ios, web, lint.
Uses the project root as the default directory."
  (interactive)
  (let* ((default-directory (project-root (project-current)))
         (script (completing-read "npm run: "
                                  '("start" "android" "ios" "web" "lint"))))
    (compile (format "npm run %s" script))))

(provide 'web__react-native)
;;; web__react-native.el ends here
