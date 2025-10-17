.PHONY: install dev test wheel publish clean

install:
	pip install -e .

dev:
	pip install -e .[dev,test]

test: dev
	coverage run -m unittest discover --start-directory tests
	coverage report

wheel:
	pip install --quiet build
	python -m build --wheel

publish: venv package
	twine check dist/*
	twine upload dist/*

clean:
	rm -rf build dist *.egg-info
