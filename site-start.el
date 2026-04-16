;;; site-start.el --- Debian utilities

;;; Make sure that we have instrumented all Debian elisp packages

;; Load debian-startup.el and run startup
(unless (boundp 'debian-emacs-flavor)
  (defconst debian-emacs-flavor 'emacs-snapshot
    "A symbol representing the particular debian flavor of emacs that's
running.  Something like 'emacs20, 'xemacs20, etc.")
  (load (format "/usr/share/%s/site-lisp/debian-startup" debian-emacs-flavor))
  ;; Now instrument all of the Debian elisp packages
  (debian-startup debian-emacs-flavor))

(add-to-list 'load-path "/usr/share/emacs/site-lisp")
