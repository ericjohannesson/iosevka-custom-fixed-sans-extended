SHELL := bash
.ONESHELL:
.SHELLFLAGS := -eu -o pipefail -O globstar -c
.DELETE_ON_ERROR:
MAKEFLAGS += --warn-undefined-variables
MAKEFLAGS += --no-builtin-rules

.PHONY: default clean

default:
	@echo 'No default target'

bin: src
	mkdir -p bin
	bash src/make-bin-css.sh ${path} > bin/iosevka-custom-css
	bash src/make-bin-path.sh ${path} > bin/iosevka-custom-path
	chmod +x bin/iosevka-custom-css
	chmod +x bin/iosevka-custom-path

clean:
	git clean -fdX

