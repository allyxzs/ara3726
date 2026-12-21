CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3726-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3726 demo
grafico:
	./bin/ara3726 grafico assets/grafico.svg
serve:
	./bin/ara3726 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3726 demo
	./bin/ara3726 grafico /tmp/ara3726-grafico.svg
	diff assets/grafico.svg /tmp/ara3726-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3726-bin
clean:
	rm -f bin/ara3726-bin
