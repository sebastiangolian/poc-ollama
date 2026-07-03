FROM ollama/ollama:latest

ARG MODEL=qwen2.5-coder:3b
ENV OLLAMA_MODEL=${MODEL}
ENV OLLAMA_MODELS=/models
ENV OLLAMA_KEEP_ALIVE=-1
ENV OLLAMA_DEBUG=false

RUN ollama serve & \
    sleep 5 && \
    ollama pull ${MODEL} && \
    pkill ollama

ENV PORT=8080
EXPOSE 8080

ENTRYPOINT ["sh", "-c", "OLLAMA_HOST=0.0.0.0:${PORT} ollama serve"]
