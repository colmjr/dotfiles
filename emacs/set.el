;;; set.el --- General Emacs settings -*- lexical-binding: t; -*-

;;; Code:

(setq ring-bell-function #'ignore)
(defalias 'pi 'pilish)

(setq-default indent-tabs-mode t
              tab-width 4)

(defun my/use-tabs ()
  "Use tab characters for indentation in the current buffer."
  (setq-local indent-tabs-mode t
              tab-width 4))

(add-hook 'rust-mode-hook #'my/use-tabs)
(with-eval-after-load 'lsp-rust
  (set-face-attribute 'lsp-rust-analyzer-mutable-modifier-face
                      nil :underline nil))
(add-hook 'rust-ts-mode-hook #'my/use-tabs)

(savehist-mode 1)

(save-place-mode 1)

(global-auto-revert-mode 1)

(when (fboundp 'pixel-scroll-precision-mode)
  (pixel-scroll-precision-mode 1))

(setq scroll-margin 7
      scroll-conservatively 101)

(set-face-attribute 'default nil :height 200 :family "JetBrains Mono")

(set-face-attribute 'fixed-pitch nil :family "JetBrains Mono" :height 1.0)

(electric-pair-mode 1)

(setq display-line-numbers-type 'relative)

(setq mode-line-percent-position t)

(line-number-mode 1)

(column-number-mode 1)

(winner-mode 1)

(windmove-default-keybindings)

(blink-cursor-mode -1)

(global-visual-line-mode 1)

(scroll-bar-mode -1)

(display-battery-mode -1)

(tool-bar-mode -1)

;; Auto-save.
(setq auto-save-default t
      auto-save-interval 300
      auto-save-timeout 20)

;; Keep recovery files out of source directories and config searches.
(setq backup-directory-alist
      '(("." . "~/.cache/emacs/backups/")))

(setq auto-save-file-name-transforms
      '((".*" "~/.cache/emacs/auto-save/" t)))

(setq auto-save-list-file-prefix
      "~/.cache/emacs/auto-save/.saves-")

;; Keep only the two newest backups per file.
(setq make-backup-files t
      backup-by-copying t
      version-control t
      kept-new-versions 2
      kept-old-versions 0
      delete-old-versions t)

(make-directory "~/.cache/emacs/backups/" t)
(make-directory "~/.cache/emacs/auto-save/" t)

;; prog mode line numbers
(global-display-line-numbers-mode -1)
(add-hook 'prog-mode-hook #'display-line-numbers-mode)
(dolist (buffer (buffer-list))
  (with-current-buffer buffer
    (when (derived-mode-p 'prog-mode)
      (display-line-numbers-mode 1))))

;;; set.el ends here
