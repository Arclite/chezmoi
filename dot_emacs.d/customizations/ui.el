;; These customizations change the way emacs looks and disable/enable
;; some user interface elements. Some useful customizations are
;; commented out, and begin with the line "CUSTOMIZE". These are more
;; a matter of preference and may require some fiddling to match your
;; preferences

;; Launch fullscreen
(toggle-frame-fullscreen)

;; Turn off the menu bar at the top of each frame because it's distracting
(menu-bar-mode -1)

;; Show line numbers
(global-display-line-numbers-mode)

;; You can uncomment this to remove the graphical toolbar at the top. After
;; awhile, you won't need the toolbar.
(when (fboundp 'tool-bar-mode)
  (tool-bar-mode -1))

;; Don't show native OS scroll bars for buffers because they're redundant
(when (fboundp 'scroll-bar-mode)
  (scroll-bar-mode -1))

;; Color Themes
;; Read http://batsov.com/articles/2012/02/19/color-theming-in-emacs-reloaded/
;; for a great explanation of emacs color themes.
;; https://www.gnu.org/software/emacs/manual/html_node/emacs/Custom-Themes.html
;; for a more technical explanation.
(add-to-list 'custom-theme-load-path "~/.emacs.d/themes")
(add-to-list 'load-path "~/.emacs.d/themes")

;; increase font size for better readability
(set-face-attribute 'default nil :height 100)

;; set font
(set-frame-font "Fira Code 19" nil t)

;; Configure base16 theme
(use-package base16-theme
  :config
  (setq base16-theme-256-color-source "colors"))

;; Uncomment the lines below by removing semicolons and play with the
;; values in order to set the width (in characters wide) and height
;; (in lines high) Emacs will have whenever you start it
;; (setq initial-frame-alist '((top . 0) (left . 0) (width . 177) (height . 53)))

;; These settings relate to how emacs interacts with your operating system
(setq ;; makes killing/yanking interact with the clipboard
      x-select-enable-clipboard t

      ;; I'm actually not sure what this does but it's recommended?
      x-select-enable-primary t

      ;; Save clipboard strings into kill ring before replacing them.
      ;; When one selects something in another program to paste it into Emacs,
      ;; but kills something in Emacs before actually pasting it,
      ;; this selection is gone unless this variable is non-nil
      save-interprogram-paste-before-kill t

      ;; Shows all options when running apropos. For more info,
      ;; https://www.gnu.org/software/emacs/manual/html_node/emacs/Apropos.html
      apropos-do-all t

      ;; Mouse yank commands yank at point instead of at click.
      mouse-yank-at-point t)

;; Set up proper macOS modifier keys
(when (eq window-system 'mac)
  (setq mac-option-modifier 'meta
        mac-command-modifier 'super))

;; No cursor blinking, it's distracting
(blink-cursor-mode 0)

;; full path in title bar
(setq-default frame-title-format "%b (%f)")

;; don't pop up font menu
(global-set-key (kbd "s-t") '(lambda () (interactive)))

;; no bell
(setq ring-bell-function 'ignore)

;; add system shortcut for toggling full screen
(global-set-key (kbd "C-s-f") 'toggle-frame-fullscreen)

;; always refresh buffers when files change
(global-auto-revert-mode t)

;; reuse windows if already open
(setq display-buffer-alist
      '(("^magit: " (display-buffer-reuse-window))
        ("\\*eshell.*\\*" (display-buffer-reuse-window))
        ("\\*shell.*\\*" (display-buffer-reuse-window))))

;; support multiple cursors
(use-package multiple-cursors
  :bind (("M-s-e" . mc/mark-next-like-this)
         ("M-s-E" . mc/mark-previous-like-this)))

;; colorful parenthesis matching
(use-package rainbow-delimiters
  :hook (prog-mode . rainbow-delimiters-mode))

;; Show keybinding hints
(use-package which-key
  :config
  (which-key-mode))
