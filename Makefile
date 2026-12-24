ingest:
	python src/ingest/load_transfermarkt.py

build:
	python src/build.py

test:
	python src/run_tests.py