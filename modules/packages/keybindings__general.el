;;; keybindings__general.el --- Leader key bindings with general.el -*- lexical-binding: t; -*-
;;; Commentary:
;; Global keybinding configuration using general.el for leader key management.
;;; Code:

(use-package general
  :config
  ;; Free up C-SPC so it can be used as a prefix
  (global-unset-key (kbd "C-SPC"))

  ;; Define the leader key
  (general-create-definer my/leader-keys
    :prefix "C-SPC")

  (declare-function my/leader-keys "keybindings__general")

  ;; Leader key bindings
  (my/leader-keys
    ;; Bookmarks
    "1"  '(:ignore t :which-key "bookmarks")
    "1d" '(bookmark-delete :which-key "delete bookmark")
    "1j" '(bookmark-jump :which-key "jump to bookmark")
    "1l" '(bookmark-bmenu-list :which-key "list bookmarks")
    "1m" '(bookmark-set :which-key "set bookmark")

    ;; Agenda operations
    "a"  '(:ignore t :which-key "agenda")
    "aa" '(org-agenda              :which-key "open agenda")
    "at" '(org-todo-list           :which-key "todo list")
    "as" '(org-agenda-schedule     :which-key "schedule")
    "ad" '(org-agenda-deadline     :which-key "deadline")
    "ac" '(org-capture             :which-key "capture")
    "ar" '(org-agenda-redo         :which-key "refresh agenda")
    "al" '(org-store-link          :which-key "store link")
    "ai" '(org-insert-link         :which-key "insert link")

    "aw" '(org-agenda-week-view    :which-key "agenda week")
    "aD" '(org-agenda-day-view     :which-key "agenda day")

    "aT" '(org-tags-view           :which-key "search by tags")
    "aS" '(org-search-view         :which-key "search all")


    ;; Buffer operations
    "b"  '(:ignore t :which-key "buffers")
    "bb" '(switch-to-buffer :which-key "switch buffer")
    "bk" '(kill-buffer :which-key "kill buffer")
    "bn" '(switch-to-next-buffer :which-key "next buffer")
    "bp" '(switch-to-prev-buffer :which-key "previous buffer")

    ;; Editing operations
    "e"  '(:ignore t :which-key "editing")
    "ed" '(duplicate-line :which-key "duplicate line")

    ;; File operations
    "f"  '(:ignore t :which-key "files")
    "ff" '(find-file :which-key "find file")
    "fs" '(save-buffer :which-key "save file")
    "fu" '(dired-up-directory :which-key "up directory")

    ;; Git/Magit
    "g"  '(:ignore t :which-key "git")
    "gc" '(magit-commit :which-key "commit")
    "gs" '(magit-status :which-key "status")

    ;; Jumps
    "j" '(:ignore t :which-key "jump")
    "j'" '(my/jump-inside-quotes :which-key "jump inside quotes")
    "j\"" '(my/jump-inside-single-quotes :which-key "jump inside single quotes")
    "j(" '(my/jump-inside-parenthesis :which-key "jump inside parenthesis")

    ;; Mark operations
    "m"  '(:ignore t :which-key "mark")
    "ms" '(set-mark-command :which-key "set mark")
    "mu" '(deactivate-mark :which-key "unset mark")


    ;; Org states toggle
    ;; STATUS (os)
    "o"  '(:ignore t :which-key "org mode")
    "osb" '(dev/move-to-backlog :which-key "move to backlog")
    "ost" '(dev/move-to-todo :which-key "move to todo")
    "osp" '(dev/move-to-progress :which-key "move to in progress")
    "osn" '(dev/move-to-next :which-key "move to next")
    "osr" '(dev/move-to-review :which-key "move to review")
    "osq" '(dev/move-to-qa :which-key "move to qa")
    "osd" '(dev/move-to-done :which-key "move to done")
    "osx" '(dev/move-to-rejected :which-key "move to rejected")
    ;; METADATA (om)
    "oms" '(org-schedule :which-key "org schedule")
    "omd" '(org-deadline :which-key "org deadline")
    "ome" '(org-set-effort :which-key "org effort")
    "omp," '(org-priority :which-key "org priority")
    "omt" '(org-set-tags-command :which-key "org set tags")
    ;; CLOCK (oc)
    "oci" '(org-clock-in :which-key "org start clock")
    "oco" '(org-clock-out :which-key "org stop clock")


    ;; Projectile project files
    "p"  '(:ignore t :which-key "projectile")
    "pf" '(projectile-find-file :which-key "find file in project")
    "ps" '(my/projectile-switch-project-short-names :which-key "switch project")


    ;; gptel
    "s"  '(:ignore t :which-key "gptel")
    "sg" '(my/gptel-ollama :which-key "GPT (Ollama)")


    ;; Terminals
    "t"  '(:ignore t :which-key "terminals")
    "tc" '(vterm-copy-mode :which-key "toggle copy mode")
    "tn" '(vterm-send-C-d :which-key "new vterm / exit")
    "tr" '(vterm-reset :which-key "reset vterm")
    "tt" '(vterm :which-key "open vterm")

    ;; Window navigation (windmove)
    "w"  '(:ignore t :which-key "windows")
    "wh" '(windmove-left :which-key "move left")
    "wj" '(windmove-down :which-key "move down")
    "wk" '(windmove-up :which-key "move up")
    "wl" '(windmove-right :which-key "move right")

    ;; Treesit
    "ts" '(:ignore t :which-key "treesitter")
    ;; Navigation - these actually exist
    "tb" '(beginning-of-defun :which-key "beginning of defun")
    "te" '(end-of-defun :which-key "end of defun")
    "tf" '(forward-sexp :which-key "forward sexp")
    "tg" '(backward-sexp :which-key "backward sexp")

    ;; Treesit-specific functions that actually exist
    "tn" '(treesit-beginning-of-defun :which-key "treesit beginning defun")
    "tp" '(treesit-end-of-defun :which-key "treesit end defun")
    "tu" '(treesit-defun-at-point :which-key "defun at point")

    ;; Query and inspection
    "td" '(treesit-inspect-mode :which-key "inspect syntax tree")
    "tc" '(treesit-query-capture :which-key "query capture")
    "ti" '(treesit-node-at :which-key "node info")

    ;; Practical navigation that works
    "ta" '(mark-defun :which-key "select current function")
    "tl" '(imenu :which-key "list functions/classes")
    ))

(provide 'keybindings__general)
;;; keybindings__general.el ends here
