BUILD_DATE := $(shell date -u +%F)
BUILD_DIR := build
BACHELORS_PDF := $(BUILD_DIR)/nicholas-assaderaghi-resume-$(BUILD_DATE).pdf
MASTERS_PDF := $(BUILD_DIR)/nicholas-assaderaghi-resume-masters-$(BUILD_DATE).pdf
MOBILE_PDF := $(BUILD_DIR)/nicholas-assaderaghi-resume-masters-mobile-$(BUILD_DATE).pdf

.PHONY: all bachelors masters mobile verify pages clean

all: bachelors masters

bachelors:
	@mkdir -p $(BUILD_DIR)
	latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir=$(BUILD_DIR) resume-bachelors.tex
	mv $(BUILD_DIR)/resume-bachelors.pdf $(BACHELORS_PDF)

masters:
	@mkdir -p $(BUILD_DIR)
	latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir=$(BUILD_DIR) resume-masters.tex
	mv $(BUILD_DIR)/resume-masters.pdf $(MASTERS_PDF)

mobile:
	@mkdir -p $(BUILD_DIR)
	latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir=$(BUILD_DIR) resume-masters-mobile.tex
	mv $(BUILD_DIR)/resume-masters-mobile.pdf $(MOBILE_PDF)

verify: all mobile
	BUILD_DATE=$(BUILD_DATE) sh tests/verify-resume-build.sh

# GitHub Pages serves the bachelor's résumé at the site root (index.pdf). The
# dated master's and master's mobile PDFs are also published, but nothing links
# to them: only someone given their exact URLs will find them.
pages: all mobile
	rm -rf pages-dist
	mkdir -p pages-dist
	cp pages/index.html pages-dist/index.html
	cp $(BACHELORS_PDF) pages-dist/index.pdf
	cp $(BACHELORS_PDF) $(MASTERS_PDF) $(MOBILE_PDF) pages-dist/

clean:
	rm -rf $(BUILD_DIR) pages-dist
