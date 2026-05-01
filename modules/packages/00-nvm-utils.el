;;; 00-nvm-utils.el --- Dynamic nvm Node path resolution  -*- lexical-binding: t; -*-
;;; Commentary:
;; Provides functions to locate the currently active nvm Node.js binary directory
;; and add it to Emacs' PATH and exec-path.
;;; Code:

(defun nvm--resolve-alias (alias &optional visited)
  "Recursively resolve nvm ALIAS to a concrete version string.
VISITED tracks aliases already seen to prevent infinite loops.
Returns a version string like \"v22.18.0\", or nil if unresolvable."
  (when (and alias (not (member alias visited)))
    (let ((alias-file (expand-file-name
                       (concat "~/.nvm/alias/" alias))))
      (if (file-readable-p alias-file)
          (with-temp-buffer
            (insert-file-contents alias-file)
            (let ((target (string-trim (buffer-string))))
              (nvm--resolve-alias target (cons alias visited))))
        ;; Not an alias file — treat as a literal version string
        (when (string-match-p "^v?[0-9]" alias)
          ;; Normalise: ensure leading "v"
          (if (string-prefix-p "v" alias) alias
            (concat "v" alias)))))))

(defun nvm-default-bin-path ()
  "Return the full path to the bin directory of the default nvm Node version.
Returns nil if nvm is not found or no default version is set."
  (let* ((default-alias-file (expand-file-name "~/.nvm/alias/default"))
         (version
          (cond
           ;; Preferred: resolve the default alias recursively
           ((file-readable-p default-alias-file)
            (with-temp-buffer
              (insert-file-contents default-alias-file)
              (nvm--resolve-alias (string-trim (buffer-string)))))
           ;; Fallback: source nvm in a login shell and ask it directly
           (t
            (with-temp-buffer
              (call-process "bash" nil t nil "-lc"
                            "source ~/.nvm/nvm.sh 2>/dev/null && nvm current")
              (let ((out (string-trim (buffer-string))))
                (when (string-match-p "^v[0-9]" out) out)))))))
    (when version
      (let ((bin-dir (expand-file-name
                      (concat "~/.nvm/versions/node/" version "/bin"))))
        (when (file-directory-p bin-dir) bin-dir)))))

(defun nvm-add-to-path ()
  "Add active nvm Node bin directory to variable `exec-path' and PATH.
The directory is added to both the Lisp variable `exec-path' and
the environment variable PATH."
  (let ((bin-dir (nvm-default-bin-path)))
    (when bin-dir
      (add-to-list 'exec-path bin-dir)
      (setenv "PATH" (concat bin-dir ":" (getenv "PATH")))
      (message "Added nvm Node bin: %s" bin-dir))
    (unless bin-dir
      (message "nvm-add-to-path: could not resolve active Node version"))))

(provide '00-nvm-utils)
;;; 00-nvm-utils.el ends here
