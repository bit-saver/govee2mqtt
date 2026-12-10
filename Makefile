
check:
	cargo check

test:
	cargo nextest run

fmt:
	cargo +nightly fmt

docker:
	docker build .

addon:
	docker buildx build addon

# This will start hass on http://localhost:7123
container:
	npm install @devcontainers/cli
	npx @devcontainers/cli up --workspace-folder .
	npx @devcontainers/cli exec --workspace-folder . supervisor_run

.PHONY: addon fmt check hass
