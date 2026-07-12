.PHONY: setup test lint run clean help

help:
	@echo "interpretable-diabetes-prediction make targets:"
	@echo "  setup       - Set up the environment with uv"
	@echo "  test        - Run quick validation of imports and basic functionality"
	@echo "  lint        - Check code style with ruff"
	@echo "  run         - Run analysis (requires Jupyter and notebook path)"
	@echo "  clean       - Remove generated artifacts"

setup:
	uv sync

test:
	uv run python3 -c "from scripts.utils import load_dataset, build_preprocessing_pipeline; import pandas as pd; print('Imports OK')"

lint:
	uv run ruff check scripts/ || true
	uv run ruff format --check scripts/ || true

run:
	@echo "To run analysis notebooks, use: uv run jupyter notebook notebooks/"
	@echo "Alternatively, execute: uv run python scripts/download_cdc_data.py"

clean:
	find . -type d -name __pycache__ -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name '*.pyc' -delete
	find . -type d -name '.ipynb_checkpoints' -exec rm -rf {} + 2>/dev/null || true
	rm -rf .pytest_cache .ruff_cache .mypy_cache
