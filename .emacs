(package-initialize)

(add-to-list 'package-archives
	     '("melpa" . "https://melpa.org/packages/"))

(global-set-key (kbd "M-x") 'smex)
(global-set-key (kbd "M-X") 'smex-major-mode-commands)
(global-set-key (kbd "C-c C-c M-x") 'execute-extended-command)

(setq inhibit-startup-screen t)
(menu-bar-mode 0)
(tool-bar-mode 0)
(evil-mode 1)
(ido-mode 1)

(setq mac-option-modifier 'meta)
(setq mac-command-modifier 'super)

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-enabled-themes '(gruber-darker))
 '(custom-safe-themes
   '("e13beeb34b932f309fb2c360a04a460821ca99fe58f69e65557d6c1b10ba18c7"
     default))
 '(package-selected-packages
   '(ac-clang async auto-complete-clang auto-complete-clang-async
	      clang-format evil flycheck-clang-analyzer
	      flycheck-golangci-lint flymake-go flymake-golangci
	      go-fill-struct go-tag gruber-darker-theme helm-smex smex)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )

(defun bury-compile-buffer-if-successful (buffer string)
  "Bury compilation buffer if succeeded without warnings."
  (when (and
         (buffer-live-p buffer)
         (string-match "compilation" (buffer-name buffer))
         (string-match "finished" string)
         (not (with-current-buffer buffer
                (save-excursion
                  (goto-char (point-min))
                  (search-forward "warning" nil t)))))
    (run-with-timer 1 nil
                    (lambda (buf)
                      (bury-buffer buf)
                      (delete-window))
                    buffer)))

(add-hook 'compilation-finish-functions 'bury-compile-buffer-if-successful)
