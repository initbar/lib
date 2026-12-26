; always follow symbolic links
(setq vc-follow-symlinks t)

; disable backup (~)
(setq make-backup-files nil)

; disable buffer (#)
(setq auto-save-default nil)

; CUA mode (C-c, C-x, C-v)
(cua-mode 1)

; Windows WSL (C-c, C-x, C-v)
(setq interprogram-cut-function
      (lambda (text)
        (let ((coding-system-for-write 'utf-16le-dos))
          (with-temp-buffer
            (insert text)
            (call-process-region (point-min) (point-max) "clip.exe")))))
