;; TODO:
;; - Allow opening pdf in same frame
;; - Run latexmk -c on quitting
;; - Display compilation errors
;; - Don't assume pdf-view is used, i.e don't set dark theme

(define-minor-mode latexmk-mode
  "Toggle LatexMK mode."
  :init-value nil
  :lighter " LatexMK ")

(defun elvnh/get-latex-pdf-name ()
  (file-name-nondirectory
       (concat (file-name-sans-extension (buffer-file-name (current-buffer))) ".pdf")))

(defun elvnh/get-latex-pdf-buffer ()
  (get-buffer (elvnh/get-latex-pdf-name)))

(defun elvnh/set-dark-theme ()
  (interactive)
  (with-current-buffer (elvnh/get-latex-pdf-buffer)
    (pdf-view-midnight-minor-mode t)))

(defun elvnh/latexmk-open-pdf ()
  (interactive)
  (find-file-other-window (elvnh/get-latex-pdf-name))
  (elvnh/set-dark-theme))

(defun elvnh/revert-pdf-buffer ()
  (let ((buf (elvnh/get-latex-pdf-buffer)))
    (if buf
        (with-current-buffer buf (revert-buffer-quick)))))

(defun elvnh/run-latexmk ()
  (interactive)
  (call-process-shell-command
   (concat "latexmk -pdf " (buffer-file-name (current-buffer))))
  (elvnh/revert-pdf-buffer))

(defun elvnh/latexmk-after-save ()
  (if (and
       (bound-and-true-p latexmk-mode)
       (eql major-mode 'latex-mode)
       (equal (file-name-extension (buffer-file-name (current-buffer))) "tex"))
      (elvnh/run-latexmk)))

(defun elvnh/start-latexmk-mode ()
  (latexmk-mode)
  (elvnh/run-latexmk))

(add-hook 'after-save-hook 'elvnh/latexmk-after-save)
(add-hook 'latex-mode-hook 'elvnh/start-latexmk-mode)
