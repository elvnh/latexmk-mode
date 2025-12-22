(define-minor-mode latexmk-mode
  "Toggle LatexMK mode."
  :init-value nil
  :lighter " LatexMK ")

(defun elvnh/get-latex-pdf-name ()
  (file-name-nondirectory
       (concat (file-name-sans-extension (buffer-file-name (current-buffer))) ".pdf")))

(defun elvnh/get-latex-pdf-buffer ()
  (get-buffer (elvnh/get-latex-pdf-name)))

;; TODO: set midnight mode when reopening too
(defun elvnh/latexmk-open-pdf ()
  (interactive)
  (find-file-other-window (elvnh/get-latex-pdf-name)))

(defun elvnh/revert-pdf-buffer ()
  (let ((buf (elvnh/get-latex-pdf-buffer)))
    (if (not (eql buf nil))
        (with-current-buffer buf (revert-buffer-quick)))))

(defun elvnh/run-latexmk ()
  (interactive)
  (call-process-shell-command
   (concat "latexmk -pdf " (buffer-file-name (current-buffer)))))

(defun elvnh/latexmk-after-save ()
  (if (and (bound-and-true-p latexmk-mode) (eql major-mode 'latex-mode))
      (progn
        (elvnh/run-latexmk)
        (elvnh/revert-pdf-buffer))))

(defun elvnh/start-latexmk-mode ()
  (latexmk-mode)
  (elvnh/run-latexmk)
  ; Enable midnight mode for the pdf automatically
  (with-current-buffer
      (find-file-noselect (elvnh/get-latex-pdf-name))
      (pdf-view-midnight-minor-mode t)))

(add-hook 'after-save-hook 'elvnh/latexmk-after-save)
(add-hook 'latex-mode-hook 'elvnh/start-latexmk-mode)
