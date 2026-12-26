CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4566-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4566 demo
grafico:
	./bin/ara4566 grafico assets/grafico.svg
serve:
	./bin/ara4566 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4566 demo
	./bin/ara4566 grafico /tmp/ara4566-grafico.svg
	diff assets/grafico.svg /tmp/ara4566-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4566-bin
clean:
	rm -f bin/ara4566-bin
