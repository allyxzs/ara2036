.PHONY: build test demo grafico serve assets check clean
build:
	go build -o bin/.ara2036-bin .
test:
	go vet ./...
	go test ./... -count=1
demo:
	./bin/ara2036 demo
grafico:
	./bin/ara2036 grafico assets/grafico.svg
serve:
	./bin/ara2036 serve
assets:
	python3 tools/make_assets.py
check: test
	./bin/ara2036 grafico /tmp/ara2036-grafico-check.svg
	diff assets/grafico.svg /tmp/ara2036-grafico-check.svg
	./bin/ara2036 demo > /dev/null
	./bin/ara2036 plan exemplo/items.json > /dev/null
clean:
	rm -f bin/.ara2036-bin
