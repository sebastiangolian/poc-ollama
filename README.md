# poc-ollama

POC: Ollama model (`qwen2.5-coder:3b`) running locally in Docker, queried via a simple web page.

## Requirements

- Docker Desktop with a RAM limit of **at least 6GB** (Settings → Resources → Memory)

## Usage

```bash
make build   # build the image (model baked in at build time)
make start   # start the container in the background on localhost:8080
make web     # local web page to query the model (http://localhost:8000)
make stop    # stop the container
```

**Note:** open `web/index.html` only via `make web`, not by opening the file directly
(`file://`) — Ollama rejects the `null` origin and requests fail with a CORS error.

