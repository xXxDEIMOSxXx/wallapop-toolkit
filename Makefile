POETRY = poetry run

.PHONY: help build up down restart logs ps install run-local test test-cov lint format pre-commit

help:
	@echo "Available targets:"
	@echo "  make install  - Install project dependencies (no package install)"
	@echo "  make lint     - Run lint checks (ruff + pylint)"
	@echo "  make format   - Auto-format code (isort + ruff format)"
	@echo "  make pre-commit   - Pre-commit checks (isort + ruff check + pylint)"

install:
	poetry install --no-root

lint:
	$(POETRY) ruff check .
	$(POETRY) pylint src

format:
	$(POETRY) isort src tests
	$(POETRY) ruff format .

pre-commit:
	$(POETRY) pre-commit run --all-files
