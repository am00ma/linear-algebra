.PHONY: sync

sync:
	mkdocs build
	rsync -a site/ linalg:/var/www/html/linear-algebra.nl/
