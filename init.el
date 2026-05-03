;;; init.el --- Modern minimal Emacs config for macOS -*- lexical-binding: t; -*-

;; ------------------------------------------------------------
;; Basic package setup
;; ------------------------------------------------------------

(require 'package)

(setq package-archives
      '(("gnu"   . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")
        ("melpa" . "https://melpa.org/packages/")))

(package-initialize)

(unless package-archive-contents
  (package-refresh-contents))

(unless (package-installed-p 'use-package)
  (package-install 'use-package))

(require 'use-package)

(setq use-package-always-ensure t)

;; ------------------------------------------------------------
;; macOS settings
;; ------------------------------------------------------------

;; Make Command key act as Meta.
(setq mac-command-modifier 'meta)

;; Make Option key usable for special characters.
(setq mac-option-modifier nil)

;; Fix PATH when Emacs is launched from GUI.
(use-package exec-path-from-shell
  :if (memq window-system '(mac ns x))
  :config
  (exec-path-from-shell-initialize))

;; ------------------------------------------------------------
;; UI cleanup
;; ------------------------------------------------------------

(setq inhibit-startup-screen t)
(setq initial-scratch-message "")
(setq ring-bell-function 'ignore)

(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)

(global-display-line-numbers-mode 1)
(column-number-mode 1)
(global-hl-line-mode 1)
(pixel-scroll-precision-mode 1)

(setq display-line-numbers-type 'relative)

;; Font.
;; Change this if you prefer another font.
(set-face-attribute 'default nil
                    :font "Monaspace Radon"
                    :height 150)(when (display-graphic-p)
  ;; English / code
  (set-face-attribute 'default nil
                      :family "Monaspace Radon"
                      :height 150
                      :weight 'regular)

  ;; Chinese
  (dolist (charset '(han cjk-misc bopomofo kana))
    (set-fontset-font t charset
                      (font-spec :family "PingFang SC")))

  ;; Symbols and emoji
  (set-fontset-font t 'symbol
                    (font-spec :family "Apple Symbols"))
  (set-fontset-font t 'emoji
                    (font-spec :family "Apple Color Emoji")))

;; Theme.
(use-package leuven-theme
  :config
  (load-theme 'leuven t))

;; Better modeline.
;;(use-package doom-modeline
;;  :init
;;  (doom-modeline-mode 1))

;; Helpful key hints.
(use-package which-key
  :init
  (which-key-mode 1))

;; ------------------------------------------------------------
;; Better defaults
;; ------------------------------------------------------------

(setq-default indent-tabs-mode nil)
(setq-default tab-width 4)

(setq make-backup-files nil)
(setq auto-save-default nil)
(setq create-lockfiles nil)

(save-place-mode 1)
(savehist-mode 1)
(recentf-mode 1)
(electric-pair-mode 1)
(global-auto-revert-mode 1)

(setq recentf-max-menu-items 50)
(setq recentf-max-saved-items 100)

;; Use y/n instead of yes/no.
(fset 'yes-or-no-p 'y-or-n-p)

;; ------------------------------------------------------------
;; Completion: Vertico + Orderless + Marginalia + Consult
;; ------------------------------------------------------------

(use-package vertico
  :init
  (vertico-mode 1))

(use-package orderless
  :custom
  (completion-styles '(orderless basic))
  (completion-category-defaults nil)
  (completion-category-overrides '((file (styles partial-completion)))))

(use-package marginalia
  :init
  (marginalia-mode 1))

(use-package consult
  :bind
  (("C-s" . consult-line)
   ("C-x b" . consult-buffer)
   ("C-x C-r" . consult-recent-file)
   ("M-y" . consult-yank-pop)
   ("M-g g" . consult-goto-line)
   ("M-g i" . consult-imenu)))

(use-package embark
  :bind
  (("C-." . embark-act)
   ("C-;" . embark-dwim)))

(use-package embark-consult
  :after (embark consult))

;; ------------------------------------------------------------
;; In-buffer completion: Corfu + Cape
;; ------------------------------------------------------------

(use-package corfu
  :custom
  (corfu-auto t)
  (corfu-cycle t)
  (corfu-preview-current nil)
  :init
  (global-corfu-mode 1))

(use-package cape
  :init
  (add-to-list 'completion-at-point-functions #'cape-file)
  (add-to-list 'completion-at-point-functions #'cape-dabbrev))

;; ------------------------------------------------------------
;; Programming
;; ------------------------------------------------------------

;; Built-in project management.
(use-package project
  :ensure nil
  :bind
  (("C-c p f" . project-find-file)
   ("C-c p p" . project-switch-project)
   ("C-c p b" . project-switch-to-buffer)
   ("C-c p s" . project-shell)))

;; Git.
(use-package magit
  :bind
  (("C-x g" . magit-status)))

;; Built-in LSP client.
(use-package eglot
  :ensure nil
  :hook
  ((python-ts-mode
    js-ts-mode
    typescript-ts-mode
    tsx-ts-mode
    go-ts-mode
    rust-ts-mode
    c-ts-mode
    c++-ts-mode) . eglot-ensure))

;; Tree-sitter helper.
(use-package treesit-auto
  :custom
  (treesit-auto-install 'prompt)
  :config
  (global-treesit-auto-mode))

;; ------------------------------------------------------------
;; Languages
;; ------------------------------------------------------------

(use-package markdown-mode
  :mode "\\.md\\'")

(use-package yaml-mode
  :mode "\\.ya?ml\\'")

(use-package json-mode
  :mode "\\.json\\'")

;; ------------------------------------------------------------
;; Quality of life
;; ------------------------------------------------------------

(use-package helpful
  :bind
  (("C-h f" . helpful-callable)
   ("C-h v" . helpful-variable)
   ("C-h k" . helpful-key)
   ("C-h x" . helpful-command)))

(use-package vterm
  :commands vterm)

;; ------------------------------------------------------------
;; Custom file
;; ------------------------------------------------------------

(setq custom-file (locate-user-emacs-file "custom.el"))

(when (file-exists-p custom-file)
  (load custom-file))

;;; init.el ends here
