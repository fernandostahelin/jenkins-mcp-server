PYTHON=python
UV=uv

.PHONY: format lint isort type-check test ci install-dev

install-dev:
	$(UV) pip install -r pyproject.toml --extra dev

format:
	$(PYTHON) -m black src

isort:
	$(PYTHON) -m isort src

lint:
	$(PYTHON) -m flake8 src

type-check:
	$(PYTHON) -m mypy src

test:
	$(PYTHON) -m pytest

ci: format isort lint type-check test
	@echo "All checks passed!"
