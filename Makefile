.PHONY: setup notebook lab test lint clean

VENV = .venv
PYTHON = $(VENV)/bin/python3
PIP = $(VENV)/bin/pip

setup:
			$(PYTHON) -m venv $(VENV) --upgrade-deps
			$(PIP) install -r requirements/requirements-dev.txt

notebook:
			$(VENV)/bin/jupyter notebook

lab:
			$(VENV)/bin/jupyter lab

test:
			$(PYTHON) -m pytest

lint:
			$(VENV)/bin/ruff check src/

clean:
			rm -rf $(VENV)
			find . -name "__pycache__" -type d -exec rm -rf {} + 2>/dev/null || true
			find . -name ".ipynb_checkpoints" -type d -exec rm -rf {} + 2>/dev/null || true
