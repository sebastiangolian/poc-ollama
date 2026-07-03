MODEL       ?= qwen2.5-coder:3b
IMAGE       ?= ollama-poc
TAG         ?= latest
CONTAINER   ?= ollama-poc-local

.PHONY: build start stop web clean

build:
	docker build --build-arg MODEL=$(MODEL) -t $(IMAGE):$(TAG) .
start:
	docker run -d --rm --name $(CONTAINER) -p 8080:8080 -e PORT=8080 $(IMAGE):$(TAG)
stop:
	docker stop $(CONTAINER)
web:
	(sleep 1 && open http://localhost:8000) &
	cd web && python3 -m http.server 8000
clean:
	docker rmi $(IMAGE):$(TAG) || true
