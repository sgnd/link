.PHONY: lint test security

lint: ## gofmt and go vet
	@test -z "$$(gofmt -l .)" || { gofmt -l .; echo "run gofmt -w ."; exit 1; }
	CGO_ENABLED=0 go vet ./...

test: ## Unit tests
	go test ./...

security: ## Known vulnerabilities in the code and its modules (govulncheck)
	# An exact version, so CI runs the tool that was checked; raise it by hand.
	go run golang.org/x/vuln/cmd/govulncheck@v1.11.0 ./...
