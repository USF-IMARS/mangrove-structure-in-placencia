.PHONY: preview publish deploy

# Fully renders every page before serving, avoiding a quarto preview race
# where the pre-render scripts (which redownload/regenerate data on every
# on-demand render) can bounce an in-flight nav click back to the previous
# page. See README.md "Local development".
preview:
	quarto preview --render all

# Renders and pushes the site to the gh-pages branch.
publish:
	quarto publish gh-pages

# Renders the whole site and pushes it to the gh-pages branch without the
# confirmation prompt or opening a browser, so it can run unattended.
# Stop any running `quarto preview` first: both re-download the field data
# in their pre-render step and can corrupt each other's copy of the xlsx.
deploy:
	quarto publish gh-pages --no-prompt --no-browser
