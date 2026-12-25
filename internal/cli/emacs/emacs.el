(package-initialize)

(add-to-list 'load-path "~/.emacs.d/custom")
(load-library "aliases")
(load-library "general")
(load-library "interface")
(load-library "packages")
(load-library "packages-config")
(load-library "shortcuts")
(load-library "syntax")
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages nil))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
(put 'downcase-region 'disabled nil)
