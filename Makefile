SHELL := bash
.ONESHELL:
.SHELLFLAGS := -eu -o pipefail -O globstar -c
.DELETE_ON_ERROR:
MAKEFLAGS += --warn-undefined-variables
MAKEFLAGS += --no-builtin-rules

.PHONY: default clean

default:
	@echo 'No default target'

bin: src/generate-bin.sh
	mkdir -p bin
	bash src/generate-bin.sh ${path} > bin/show-iosevka-custom-css
	chmod +x bin/show-iosevka-custom-css

clean:
	git clean -fdX

