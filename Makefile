# Makefile
# Bootstrap project using conda + poetry (executing poetry inside conda env)

SHELL := /bin/bash
.SHELLFLAGS := -eu -o pipefail -c

PROJECT := $(notdir $(CURDIR))
ENV_FILE := environment.yml
PYPROJECT := pyproject.toml

.PHONY: init check-tools rewrite-env create-env poetry-init ensure-package-mode install info clean

init: check-tools create-env poetry-init ensure-package-mode install info

check-tools:
	@command -v conda >/dev/null 2>&1 || { echo "ERROR: conda not found in PATH"; exit 1; }

rewrite-env:
	@echo "==> Syncing environment.yml name with project ($(PROJECT))"
	@sed -i "s/^name:.*/name: $(PROJECT)/" $(ENV_FILE) || true

create-env: environment.yml
	@echo "==> Checking if conda environment exists"
	@if ! conda env list | awk '{print $$1}' | grep -qx "$(PROJECT)"; then \
		echo "==> Creating conda environment: $(PROJECT)"; \
		conda env create -n "$(PROJECT)" -f $(ENV_FILE); \
	else \
		echo "==> Environment $(PROJECT) already exists (skipping creation)"; \
	fi

poetry-init:
	@echo "==> Ensuring pyproject.toml exists"
	@if [ ! -f $(PYPROJECT) ]; then \
		echo "==> Initializing poetry inside conda env"; \
		conda run -n "$(PROJECT)" poetry init -n; \
	else \
		echo "==> pyproject.toml already exists (skipping poetry init)"; \
	fi

ensure-package-mode:
	@echo "==> Ensuring package-mode=false in pyproject.toml"
	@if [ -f $(PYPROJECT) ]; then \
		if ! grep -q "\[tool.poetry\]" $(PYPROJECT); then \
			echo "" >> $(PYPROJECT); \
			echo "[tool.poetry]" >> $(PYPROJECT); \
			echo "package-mode = false" >> $(PYPROJECT); \
		elif ! grep -q "package-mode" $(PYPROJECT); then \
			sed -i '/^\[tool.poetry\]/a package-mode = false' $(PYPROJECT); \
		fi \
	else \
		echo "ERROR: pyproject.toml not found"; \
		exit 1; \
	fi

install:
	@echo "==> Installing dependencies via poetry (inside conda env)"
	conda run -n "$(PROJECT)" poetry install

info:
	@echo "==> Poetry environment info"
	conda run -n "$(PROJECT)" poetry env info

clean:
	@echo "==> Removing conda environment $(PROJECT)"
	conda env remove -n "$(PROJECT)"