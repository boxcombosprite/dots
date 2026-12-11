;;; ... -*- lexical-binding: t -*-

(use-package eglot
  :bind (:map eglot-mode-map
	      ("<f7>" . 'eglot-momentary-inlay-hints))
  :config
  (add-to-list 'eglot-server-programs '(csharp-mode . ("roslyn-language-server" "--stdio" "--autoLoadProjects"))))
