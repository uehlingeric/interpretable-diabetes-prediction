.PHONY: setup test lint run clean help

help:
	@echo "interpretable-diabetes-prediction make targets:"
	@echo "  setup       - Set up the environment with uv"
	@echo "  test        - Validate package installation"
	@echo "  lint        - Check code style with ruff"
	@echo "  run         - Run analysis (requires Jupyter and notebook path)"
	@echo "  clean       - Remove generated artifacts"

setup:
	uv sync

test:
	uv run python3 -c "import pandas, sklearn, xgboost, seaborn, matplotlib; print('Core dependencies OK')"

lint:
	uv run ruff check scripts/ || true

run:
	@echo "To run analysis notebooks, use: uv run jupyter notebook notebooks/"

clean:
	find . -type d -name __pycache__ -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name '*.pyc' -delete
	find . -type d -name '.ipynb_checkpoints' -exec rm -rf {} + 2>/dev/null || true
	rm -rf .pytest_cache .ruff_cache .mypy_cache
