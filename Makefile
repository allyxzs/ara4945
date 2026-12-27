CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4945-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4945 demo
grafico:
	./bin/ara4945 grafico assets/grafico.svg
serve:
	./bin/ara4945 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4945 demo
	./bin/ara4945 grafico /tmp/ara4945-grafico.svg
	diff assets/grafico.svg /tmp/ara4945-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4945-bin
clean:
	rm -f bin/ara4945-bin
