;;; ... -*- lexical-binding: t -*-

(add-hook 'csharp-mode-hook 
	  (lambda ()
	    (setq-local indent-tabs-mode nil)
	    (setq-local tab-width 4)))
