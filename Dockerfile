FROM python:3.12-slim

WORKDIR /app

COPY pyproject.toml setup.py* README.md ./
COPY src/ ./src/

RUN pip install --no-cache-dir . spacy && \
    python -m spacy download en_core_web_sm

# The app reads from ~/.claude/projects/ — mount this from the host at runtime.
# Example: docker run -it --rm -v ~/.claude:/root/.claude claude-extractor
VOLUME ["/root/.claude"]
