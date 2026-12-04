;; =======================================
;; FILE DI CUSTOMIZZAZIONE
;; =======================================

;; fa in modo che il file .emacscustom venga aperto in lisp mode
(add-to-list 'auto-mode-alist '("\\.emacscustom\\'" . emacs-lisp-mode))

;; set and load the location of customization file (theme options)
(setq custom-file "~/.emacscustom")
(load custom-file)

;; =======================================
;; GESTIONE DEI REPOSITORY DEI PACCHETTI
;; =======================================

;; --- add melpa to pakcage archives ---
(require 'package) ;; use emacs package system
;; add melpa repository to archives list
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize) ;; turn emacs package system on

;; =======================================
;; IMPOSTAZIONI EDITOR DI TESTO
;; =======================================

;; --- general settings ---
(tool-bar-mode -1) ;; remove toolbar
(menu-bar-mode -1) ;; remove menu bar
(scroll-bar-mode -1) ;; remove scroll bar
(setq inhibit-startup-screen 1) ;; remove splash screen

;; --- number line ---
(global-display-line-numbers-mode 1) ;; display number
(setq display-line-numbers-type 'relative) ;; display relative number

;; ======================================
;; IMPOSTAZIONI MINIBUFFER
;; ======================================

;; --- ido-mode ---
(ido-mode 1) ;; enable ido-mode
(ido-everywhere 1) ;; enable ido-mode fore every buffer (not M-x)
(setq ido-enable-flex-matching t) ;; enable flex matching

;; ======================================
;; PACCHETTI ESTERNI
;; ======================================

;; Pacchetti da repository
(add-to-list 'package-selected-packages 'dash)
(add-to-list 'package-selected-packages 'lsp-mode)
(add-to-list 'package-selected-packages 'magit-section)

;; --------- MACAULAY 2 ----------------
;; Macaulay 2 start
(load "~/.emacs.d/ext/.emacs-Macaulay2" t)
;; Macaulay 2 end

;; --------- LEAN ---------------------
;; Lean4 start
(add-to-list 'load-path "~/.emacs.d/ext/.emacs-lean4")
(require 'lean4-mode)
(add-to-list 'auto-mode-alist '("\\.lean\\'" . lean4-mode))
;; Lean4 end

(setq package-install-upgrade-built-in t)

;; ---------- AUCTEX -------------------
;; Auctex-Latexmk configuration
(require 'auctex-latexmk)
(auctex-latexmk-setup)

;; ---------- DECOMPRESS ---------------
;; Pacchetto creato da me che decomprime uno zip cliccando il tasto z
(load "~/.emacs.d/ext/decompress.el" t)

;; --------- AGDA ---------------------
;; codice generato da agda con il comando agda-mode su terminale
(load-file (let ((coding-system-for-read 'utf-8))
                (shell-command-to-string "agda --emacs-mode locate")))

;; ==========================================
;; CONFIGURAZIONE TASTIERA
;; ==========================================

;; (1) CONFIGURAZIONE PER HOMEBREW EMACS STANDARD (NEXTSTEP (ns))

  ;; (1.1) TASTO COMMAND
  (setq ns-command-modifier 'meta)          ; Command sinistro = Meta
  (setq ns-right-command-modifier 'super)   ; Command destro = Super (Tastiera normale macOS)

  ;; (1.2) TASTO OPTION
  (setq ns-option-modifier 'none)     ; Opzione = Tastiera normale macOS

  ;; (1.4) TASTO ALTERNATE (SOLO PER VERSIONI RECENTI)
  (setq ns-alternate-modifier 'none)     ; (Per versioni recenti) Opzione = Tastiera normale macOS

;; (2) PER emacs-mac: sostituire "ns" con "mac" nelle variabili
