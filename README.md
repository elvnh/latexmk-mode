# latexmk-mode

A simple minor mode for Emacs for live previewing LaTeX documents. It works by running `latexmk` on
on the edited function and creating a PDF from it. It then refreshes the buffer viewing the PDF file if it exist,
so that the user doesn't need to do so themselves and can comfortably live preview the document from
within Emacs.

## Installing
Either copy-paste the contents of `latexmk-mode.el` into your Emacs init-file, or download it and add the following line to your init file:
```lisp
(load-file "/path/to/latexmk-mode.el")
```

The path will need to be replaced with the actual path to `latexmk-mode.el`.

Then, if you want `latexmk-mode` to start every time you start editing a LaTeX file, you may want to add the following line to your init file:
```lisp
(add-hook 'latex-mode-hook 'elvnh/start-latexmk-mode)
```

## Usage
When `latexmk-mode` is active, each time a LaTeX buffer is saved, the mode will create a PDF for the
document and revert the PDF buffer if it's open.

To show the PDF buffer, or reopen it if it was closed, call `(elvnh/latexmk-open-pdf)`. Currently, this
will always open it in the other frame.

If for some reason you want to manually compile the document and refresh the PDF buffer
command, you can simply call `(elvnh/run-latexmk)` yourself.
